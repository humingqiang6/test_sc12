// Fill out your copyright notice in the Description page of Project Settings.

#include "PlayerInputHandler_abc123.h"
#include "Engine/Engine.h"
#include "GameFramework/PlayerController.h"
#include "GameFramework/Character.h"
#include "Components/InputComponent.h"
#include "GameFramework/PlayerInput.h"

// Sets default values
APlayerInputHandler_abc123::APlayerInputHandler_abc123()
{
 	// Set this character to call Tick() every frame.  You can turn this off to improve performance if you don't need it.
	PrimaryActorTick.bCanEverTick = true;
}

// Called when the game starts or when spawned
void APlayerInputHandler_abc123::BeginPlay()
{
	Super::BeginPlay();
	
}

// Called every frame
void APlayerInputHandler_abc123::Tick(float DeltaTime)
{
	Super::Tick(DeltaTime);

}

// Called to bind functionality to input
void APlayerInputHandler_abc123::SetupPlayerInputComponent(UInputComponent* PlayerInputComponent)
{
	Super::SetupPlayerInputComponent(PlayerInputComponent);
	
	// Bind movement events
	if (UInputComponent* PlayerInputComponentRef = Cast<UInputComponent>(PlayerInputComponent))
	{
		// Movement
		PlayerInputComponentRef->BindAxis("MoveForward", this, &APlayerInputHandler_abc123::MoveForward);
		PlayerInputComponentRef->BindAxis("MoveRight", this, &APlayerInputHandler_abc123::MoveRight);
		
		// Actions
		PlayerInputComponentRef->BindAction("Jump", IE_Pressed, this, &APlayerInputHandler_abc123::StartJump);
		PlayerInputComponentRef->BindAction("Jump", IE_Released, this, &APlayerInputHandler_abc123::StopJump);
		PlayerInputComponentRef->BindAction("Fire", IE_Pressed, this, &APlayerInputHandler_abc123::Fire);
	}
}

void APlayerInputHandler_abc123::MoveForward(float Value)
{
	if (Value != 0.0f)
	{
		// Add forward movement
		AddMovementInput(GetActorForwardVector(), Value);
	}
}

void APlayerInputHandler_abc123::MoveRight(float Value)
{
	if (Value != 0.0f)
	{
		// Add right movement
		AddMovementInput(GetActorRightVector(), Value);
	}
}

void APlayerInputHandler_abc123::StartJump()
{
	bPressedJump = true;
}

void APlayerInputHandler_abc123::StopJump()
{
	bPressedJump = false;
}

void APlayerInputHandler_abc123::Fire()
{
	// Add firing logic here
	if (GEngine)
	{
		GEngine->AddOnScreenDebugMessage(-1, 1.5f, FColor::Red, TEXT("Fire pressed!"));
	}
}