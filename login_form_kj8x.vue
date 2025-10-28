<template>
  <div class="login-container">
    <form @submit.prevent="login" class="login-form">
      <h2>Вход в систему</h2>
      
      <div class="form-group">
        <label for="email">Email:</label>
        <input 
          type="email" 
          id="email" 
          v-model="email" 
          required 
          :class="{ 'error': errors.email }"
        />
        <span v-if="errors.email" class="error-message">{{ errors.email }}</span>
      </div>
      
      <div class="form-group">
        <label for="password">Пароль:</label>
        <input 
          type="password" 
          id="password" 
          v-model="password" 
          required 
          :class="{ 'error': errors.password }"
        />
        <span v-if="errors.password" class="error-message">{{ errors.password }}</span>
      </div>
      
      <div class="form-group">
        <button type="submit" :disabled="loading" class="submit-btn">
          {{ loading ? 'Вход...' : 'Войти' }}
        </button>
      </div>
      
      <div v-if="error" class="error-message error-global">
        {{ error }}
      </div>
    </form>
  </div>
</template>

<script>
export default {
  name: 'LoginForm',
  data() {
    return {
      email: '',
      password: '',
      loading: false,
      error: null,
      errors: {}
    }
  },
  methods: {
    validateForm() {
      const newErrors = {}
      
      if (!this.email) {
        newErrors.email = 'Email обязателен'
      } else if (!this.validateEmail(this.email)) {
        newErrors.email = 'Неверный формат email'
      }
      
      if (!this.password) {
        newErrors.password = 'Пароль обязателен'
      } else if (this.password.length < 6) {
        newErrors.password = 'Пароль должен содержать не менее 6 символов'
      }
      
      this.errors = newErrors
      return Object.keys(newErrors).length === 0
    },
    
    validateEmail(email) {
      const re = /^[^\s@]+@[^\s@]+\.[^\s@]+$/
      return re.test(email)
    },
    
    async login() {
      if (!this.validateForm()) {
        return
      }
      
      this.loading = true
      this.error = null
      
      try {
        // Здесь будет логика аутентификации
        // Например: await this.$auth.login(this.email, this.password)
        console.log('Login attempt with:', { email: this.email, password: this.password })
        
        // Имитация API вызова
        await new Promise(resolve => setTimeout(resolve, 1000))
        
        // В реальном приложении здесь будет обработка успешного входа
        alert('Вход выполнен успешно!')
      } catch (err) {
        this.error = 'Ошибка входа. Пожалуйста, проверьте данные и попробуйте снова.'
        console.error('Login error:', err)
      } finally {
        this.loading = false
      }
    }
  }
}
</script>

<style scoped>
.login-container {
  display: flex;
  justify-content: center;
  align-items: center;
  min-height: 100vh;
  background-color: #f5f5f5;
}

.login-form {
  background: white;
  padding: 2rem;
  border-radius: 8px;
  box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
  width: 100%;
  max-width: 400px;
}

.form-group {
  margin-bottom: 1rem;
}

label {
  display: block;
  margin-bottom: 0.5rem;
  font-weight: bold;
  color: #333;
}

input {
  width: 100%;
  padding: 0.75rem;
  border: 1px solid #ddd;
  border-radius: 4px;
  font-size: 1rem;
  box-sizing: border-box;
}

input.error {
  border-color: #e74c3c;
}

button {
  width: 100%;
  padding: 0.75rem;
  background-color: #3498db;
  color: white;
  border: none;
  border-radius: 4px;
  font-size: 1rem;
  cursor: pointer;
}

button:hover:not(:disabled) {
  background-color: #2980b9;
}

button:disabled {
  background-color: #bdc3c7;
  cursor: not-allowed;
}

.error-message {
  color: #e74c3c;
  font-size: 0.875rem;
  margin-top: 0.25rem;
  display: block;
}

.error-global {
  margin-top: 1rem;
  padding: 0.75rem;
  background-color: #fadbd8;
  border: 1px solid #e74c3c;
  border-radius: 4px;
  text-align: center;
}

h2 {
  text-align: center;
  margin-bottom: 1.5rem;
  color: #333;
}
</style>