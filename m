Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795949997;
	b=gPZ0L5BJ4s+4woGCOen6Qp4RdJvnVHKG9VJFFlKv5FpqMSp+o88I6sF5SGWdnaHaNfaP
	 3viIh9znFJSOSRI6iQH4GWrKwOaMpC4vaPA0Rl88LKn/6xsjoGaJUQlhsQIdjLl6DYcoT
	 d5Tv349BOlTNHLFubDfBRRmcsdzmTybjBQfgF/El1JH5LUi+jpRM8AuRnVED6sSkE09Ne
	 fks9AsFJNMsFhc5JBpOJIcLLpNnGFzDGb9ORkdxdouKIECT+qw4wf2jImwocnWAfGu5g/
	 H+HV7mpYz4aimHXtXNlU4RoTldLXC/VE5bZMR5v1V0fa9lT5CQYkfXFryM8gLlQy82Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795949997;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Content-Type:Content-Transfer-Encoding;
	bh=7DaiQJ8pXs3nuNyyOrva82NfWbLNrtYqJDZF0h2sn7c=;
	b=bc7yKZWeDuf4JdKLYOSRtH+jX6UKgoqiw1dtgN7mgUZDj9K2UpL+CW4TWJ9t0z87x0Ni
	 iKU6qQ2ULvwe9j1/zFAKWs1cWtnAYQfonGIQ2vE2IxUk2l8BXgq69XR0MBNV48cNHhyAf
	 4XKFSkv47C82eafHow47wXR24o7e3qwSuDsRJdzEJkXgYQc7HdNOGLBBr0BZWTgq+q+or
	 Ebj23LIYjjD7cZIdF47IeSn5nJVMDHkxa9Pe9E6uZBmVxZnhNbwTjrJa/jpBf2VxTjpGX
	 8IVk/8qmPJ3RNSoaJmDpshzZ6F8vNop6rh7/3eGpYgwP2Q9xKeN7HpP5J5PdRZr5lUg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ME73REH+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.171
Received: from mail-lj1-f171.google.com (mail-lj1-f171.google.com [209.85.208.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29541606A329
	for <linux-arm-msm@vger.kernel.org>; Sun, 29 Nov 2026 10:59:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29541606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ME73REH+
Received: by mail-lj1-f171.google.com with SMTP id 38308e7fff4ca-3ae5ab4fcdcso68652641fa.3
        for <linux-arm-msm@vger.kernel.org>; Sun, 29 Nov 2026 02:59:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795949995; cv=none;
        d=google.com; s=arc-20260327;
        b=hGVX0OLxonSnq4ZrI8uYSWxaGpryOiyZJNnbJTQwL3kbL92LrTOaWgkdqZDUio+IEm
         fhvQE83Xc+05ucue/NoDgbQXeMFsgy21QIo4b2Ri8fjtKyGnUI40HJFxk8NMEJgfhEQr
         e9vp8qwKBZ4KJe0+zAIue1mSOVsF4ZYZCrBci92q4x5RMidiB3aRvSRatNcStVaBZHHi
         7yIh6E1t2btEvbSqi58B1u0szsi+CpbJoJvQFJSE7KQDNXzUO7zg63m/ZyG107eSrCQy
         CJMUtC7GZfhji9aEL18951jD1zqcbI4izcYcVqQoLpgEfY+ZzDiUzUSbgZUvXzLeAUc2
         Ratg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:to:subject:message-id:date:from
         :mime-version:references:in-reply-to:dkim-signature;
        bh=7DaiQJ8pXs3nuNyyOrva82NfWbLNrtYqJDZF0h2sn7c=;
        fh=aJQe19hBxwurQuh/99CXLPzxjN1NGYDwTuiYGlu3/qQ=;
        b=MakjTmnYUuedB8j8fAvHKkRwkujsBXD+q9QDWyyOFnWJ9e7HrU5mz0zpp37M3okvlG
         hU+ZMDGEqc8SkqFA1Urj6xZ1L8MBr8FBrvl/OjOIiorWKa73PrFa7CJwLulAj6dLw+Hd
         bJor3GaxvV1mvfoDFDs1Nt7P1gXx1ZCVDO98X0ITYT8gCVJrx2lokXKiquieIo3mMZ/g
         AG7C9cDbxBUldWmPMaeanWyBSWN3ol3kW0iScHMjbNhxrTMPBizkEsnTV2vGZeUevp32
         3+GdmhGDR65IoMNpc0OesRmuHeMo0iELpNTK3VM3JvZs9Iy8DiK0Qa86H8jYHedP9p3D
         wRmg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795949995; x=1796554795; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:mime-version:references:in-reply-to:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7DaiQJ8pXs3nuNyyOrva82NfWbLNrtYqJDZF0h2sn7c=;
        b=ME73REH+EF/cKzC3uvMRRnJfPvRRl79Qxslq/A9dLgMBNr/ZaSTgnndy9ScE2kdbSX
         oY+QQM4bi/SQMbhc/+8TdlBQ/3etP9A0kh8WXD3PiS5wWAl8HKrP1P3mMMX2gDmNsM6g
         NttjhLVJJL8lKF1mkvpOalsrZHPzudmDSVxBBHOZ2M1rwBK1kTryGjLM3jpn6cecbysH
         zdn8qnYy0RqYsgl1Oele2uyBAH6yDFSJVD2Fq7wzqD+M096bu9Dbiio1mZFv9CpwCGr3
         cv4yViN1o9RZRx4ofwRMHDHfNoI/D+PvLnnDlB506Fi/O32nBnqpV09l6I9kqgk7wVU0
         SkJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795949995; x=1796554795;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:mime-version:references:in-reply-to:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7DaiQJ8pXs3nuNyyOrva82NfWbLNrtYqJDZF0h2sn7c=;
        b=tY8Ij7iRgaCYLu/CXnILGAml4mD8++piwiP/jwI86FldQFWtV6bY4OyyA22vQywyZq
         MHcAdOIAJxYN5Mi86iRflv/jmo753MfrS3oT96pvdinb9hUQlwZGTTSJJ80XJf3AUVXO
         uPstjvnDBA5vLVI/VqYQ/Mj5Y7ggUzK8N54gJGUgzFJuswqM8TgSjKRebnb320X5Dbnx
         elvdU0ib1mx+fvhK5QI3NhBBYICbOGaqyNi2VMqRJGs8smBJl++aMU3r1q0v1NHE2Fob
         jkparxlbc6Fh53+hK2Q+fz9wRE0xqLYQWjWoYBzE8axRdI8F94IFsb+H07UPYVvoIGCn
         rMKA==
X-Forwarded-Encrypted: i=1; AL+hErGIU5udCUWs2Yk/75buOvOCrHGK7UxPcghgAKuz/J1EbvtEN3R4WfmJ90Yv6bjSJ2k6u6FfbsyOEk2pEddZ@vger.kernel.org
X-Gm-Message-State: APuU4Z8lqRyqL6SLLsUlwxjVQ4/EqSEEMgfBH+8W6xxq+nPuAX4TTlKA
	77ucDwTfmH7dphdatqsvPScDV7JEfYVIAQfIRjuKeUI/qCfqtai2idLIBUpGlshzHII9RoxJqLw
	Sp8XCKqipPZyftcN+Buw7pDM8ssPqhbo=
X-Gm-Gg: AZFdTZc2I4sjv46EtbGJiM4OM8t/dWnDoGgPKXjvRzvGV1UpOeeNc1Z59f9q14W9f/s
	/ex3p+dfc1VnN2T6NChpa0OKBE8FJOXz53tLxjKV+AuqepW0NQTCmdBGiQLzLAS10Mo8nNY2VJs
	8NikQ1tlISMMetDMg6pRiJiDZe7xk6eEgqLLvDCTxK/DeZDgchwJlk+CzRwOsu4Vb/Cx7nUlQYe
	WPd3hNSwasDhOSemOya0VuxM7q7V2vaIptkYeHsj78I9YUkfAmpQXRvGJeP6pe3PyPMz+XfawJu
	mRkcek4xVzpiEf/wGql3A2Rg8t3snSQ/3yOAmt0j8mqZnFuZLM39nz76WeetKnPY8IZk6yM4jEj
	b3J7C6Fs0WHXoS73ZKxG9GQgoR0fQHQh6AK4=
X-Received: by 2002:a05:6512:31c3:b0:5c1:465b:ebe3 with SMTP id
 2adb3069b0e04-5c1bc7be4b6mr9631224e87.13.1795949995044; Sun, 29 Nov 2026
 02:59:55 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 29 Nov 2026 10:59:54 +0000
In-Reply-To: <179591300298.3135.15100657932490371907@kernel.org>
References: <20261125-qcom-ipa-sc8180x-v1-2-48a889acbe6b@gmail.com> <179591300298.3135.15100657932490371907@kernel.org>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Robert IJtsma <robertijtsma@gmail.com>
Date: Sun, 29 Nov 2026 10:59:54 +0000
X-Gm-Features: Aa3M54oG2RKMvsnxEIuRNIWKlz17bZ5cGKx8ClcvlIF9t_Z9wy2WwQJAi41dG_Q
Message-ID: <CAPcTEm9e9fB+zR7YLMRk9JuAJU5aSzgq36Mpycu0D=Jx_TVBhw@mail.gmail.com>
Subject: Re: [PATCH net-next 2/3] net: ipa: add IPA v4.1 register definitions
To: netdev-bot+sashiko@kernel.org, robertijtsma@gmail.com, 
	andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org, 
	conor+dt@kernel.org, elder@kernel.org, linux-arm-msm@vger.kernel.org, 
	netdev@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Nov 29, 2026 at 12:43:22AM +0000, netdev-bot+sashiko@kernel.org wro=
te:
> - [Medium] The new IPA v4.1 table in drivers/net/ipa/reg/ipa_reg-v4.1.c
>   (line 182) puts IDLE_INDICATION_CFG at 0x00000220.
> - [Low] In drivers/net/ipa/reg/ipa_reg-v4.1.c, reg_ipa_tx_cfg_fmask
>   (lines 156-157) defines SSPND_PA_NO_START_STATE =3D BIT(18) and=E2=80=
=A6

Note that this review ran against v1, which was already superseded by v2:
https://lore.kernel.org/r/20261126-qcom-ipa-sc8180x-v2-0-89eba621da95@gmail=
.com

1. IDLE_INDICATION_CFG at 0x00000220 is intentional and matches the IPA v4.=
1
   hardware. In Qualcomm's downstream ipahal_reg.c, [IPA_HW_v3_5] defines
   IPA_IDLE_INDICATION_CFG at 0x00000220, which IPA_HW_v4_0 and IPA_HW_v4_1
   inherit unchanged; the register only moved to 0x00000240 starting in
   [IPA_HW_v4_2] (matching the historical version >=3D IPA_VERSION_4_2 chec=
k in
   upstream ipa_reg.h before the per-version register table split).

2. The remaining points from the v1 review on patches 2/3 and 3/3 (dropping
   the v4.2+ SSPND_PA_NO_* fields in reg_ipa_tx_cfg_fmask, matching
   AP_COMMAND_TX tre_count =3D 256 to event_count, dropping unused modem-ow=
ned
   endpoints, using symbolic resource enums and BIT(BCR_*) flags, and
   cleaning up the header/comments) are already addressed in v2.

Best regards,
Robert
