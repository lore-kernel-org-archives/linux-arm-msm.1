Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.96
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434613;
	b=SIc6sM6kZGNI6S0TCjQbHr/d1lJaIPYmMoEGL+XymtyuHuqLfd86omg6JhVOO9jWskLd
	 EVBPe5DU5kx09Z7g1rvKTIEBNdv+3wOs1kV/GGyvN+Q7f4AB6rWe+xL3MjoiaoO8LmfAM
	 w0u2NhfDIPYcmYfSqHwuC8sr/UPOGhwPQo0eJz2w8JEcEm+3bzAoYICOd0lV1zl/3xxmu
	 4d4zfu+SjZnLnM98NUsaarleoqTq8pz9o6gsnAJSxRzL352rspK2hnwto/o9xGVOZJEcA
	 auZ4qBC1KSTdaq8HGI4LCo3uloCG8WfrwpfwG6O4y5Q7CeGOFbaflc0+oARsKuD/uJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434613;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=4XZ9/Xr6sORmBFqMD0CksGywLJIZginiTByT5xWVnfo=;
	b=3j/jDTpIIAIkpoXF/Q0eQCwTLvqY/cEaqtOm7N7NLqvpzVgS/ocq7vEck+2G51e6As9+
	 ty79HNClpJadmdHNCOtaN3zf6CL5v/RTCNc5KyvnNb2vtaqdWPNWTyXA5Km6BucenfiMj
	 eEJb0BvRImNzbhDp2oMDxCyR8N3V48J89586DaRgXMdqTbnq8TK/CQdxe1k2tmeAzratx
	 tVhDAcYmswUeVMSpUoJTCzfmnEVKko00KjMir8nFk5GOYE6bn8LJ5OF+0aE7J6cBRwOJx
	 O5HSh5BeJ7b0F8D9H9DQLlPHBcXbqdXJulg7V9eufFPbqNHDurPVeW7RVwWijCthm/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=ZWc+Dtww;
	arc=none smtp.remote-ip=79.135.106.96
Received: from mail-10696.protonmail.ch (mail-10696.protonmail.ch [79.135.106.96])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 039E8606A321
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 15:23:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 039E8606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=ZWc+Dtww
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797434600; x=1797693800;
	bh=4XZ9/Xr6sORmBFqMD0CksGywLJIZginiTByT5xWVnfo=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=ZWc+DtwwFgxDieesMo47HlGj0p0I84TGRaO0y+6ErnopcPAuI9hzF6UmYhXoy+8jf
	 6N2QCIzDUuoCHVWfMdFEEI7h+sJ0FoIqKlF5wKbD8vMj2/asin71FCm7f0nENrNzxD
	 4Jj0DrxMw+ODVu0XFsEYl1EFPIk2RY+7joXIWaYTZZLpBHFD8hHxwt9LI8UYDShdu/
	 7SaOhOYuZ1Ir3VoSfueYSAlOcwFL6foLrvuN00ZePatL2v3p5knPBalb07f7lrjBr2
	 GhqCBX8PbMOZtBaCV4qSyb5pKeZ4QUYc5DtnsS9M1re9dO/y56/b5QX/jLECkHCzOe
	 ZX09lPZKY0bOQ==
Date: Wed, 16 Dec 2026 15:23:17 +0000
To: devopenm@proton.me
From: Devon Openheim <devopenm@proton.me>
Cc: Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>, linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 2/3] arm64: dts: qcom: msm8937: add usb-role-switch to usb
Message-ID: <Mxw3sAtk10FjkRXlx85vMjM499qu44ntw375ipNkVdcrZcLwLc4crWc2sv1vgZYK02XZQtT13cQWP0r0oUw_RzDiKddzCpDI60dHphoq1lg=@proton.me>
In-Reply-To: <20261216-b4-montana-dts-v4-2-b2dfef9bcbf0@proton.me>
References: <20261216-b4-montana-dts-v4-0-b2dfef9bcbf0@proton.me> <20261216-b4-montana-dts-v4-2-b2dfef9bcbf0@proton.me>
Feedback-ID: 195534043:user:proton
X-Pm-Message-ID: 2453d2d8ec165ed1739f9e64e7c2cd2b9a495803
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi Konrad,

A quick follow-up after checking ChipIdea's usb-role-switch handling:
unlike dwc3, ci_hdrc_probe() unconditionally registers ci->role_switch
whenever usb-role-switch is present, which makes hw_read_otgsc(),
hw_write_otgsc(), and ci_hdrc_msm_notify_event() override hardware
VBUS/ID detection on boards without a role-switch provider or extcon
(including dr_mode =3D "peripheral").

None of the other mainline qcom,ci-hdrc SoC .dtsi files set
usb-role-switch (only apq8039-t2.dts and msm8916-ufi.dtsi set it at
board level). Would you prefer to keep it in msm8937.dtsi or move it
back to msm8937-motorola-montana.dts for v5?
