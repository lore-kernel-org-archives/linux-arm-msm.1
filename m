Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.209
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796314280;
	b=JZ8Q8U40FZjZYwSsbcVtwRdsOX5+BKtJaHlEE0aJVj1ZbqoOwFOwVRfqbzy1IPO3PTrS
	 orTcG0xSjeSEvk5JZ4kCtsC3R706qm9qDXdDPWVc1L4zJKih4S0sZZTBzE5Nf8eOzOL5a
	 TlmcW4Ou/Auj5LW0POM6jkfomh6pLhpgF1VisfxT0apSXXscbQmt9L2gLY5VNLyLAc/5x
	 Go7QEffF14chXaJ5q7VkAm9GY+OMWF8Vu6+pRrn+57TVzkkmVlaFiii2ic2wlJ+VDRl+l
	 V2iW4Ybp+GkNUJbfIrh0HDn9QOWFYtVOvcXqp295DpG5IceKP0dANa6ER043m0HSiNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796314280;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:CC:Subject:User-Agent:
	 In-Reply-To:References:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=uaOh/37/2dZogWf2n/ToE7GHGfJ4Zlwi4bEF4HziW/w=;
	b=5AXWSS+6KbJVM6Ml8I3V1/2bIDrBB0GeerP7AR3Lh3EQa4mikjvtb3R2go/quLtapEpv
	 vmIazowF4AkY/bFZGGy7FGPoJJK3/ZUQTsq5NRqTzB0UaGvPvXDMwtVDsGOxXcXQDYWXX
	 qx+EDOBGAMcIqxpZACavAi4RHOwDP/VuOoB/FWXIV9rfLh7JWBYIbQuM1NKKQSZMxkjJh
	 omTbW6toKUYQz3ZBT47jCdg8UqnTmI2B42ALOVd1TFnxzndJ56i6eiwaGuWV3jqEFOqst
	 7/efc8IcMvMmV4nBwAydx/KDG6HYkGMQcWkhwo7LFMBg+JfZjff/sx06ZgNpW4PTI7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=packett.cool;
	spf=pass smtp.mailfrom=packett.cool;
	dkim=pass header.d=packett.cool header.i=@packett.cool header.a=rsa-sha256 header.s=key1 header.b=Ib8oSX8K;
	arc=none smtp.remote-ip=95.215.58.209
Received: from mta1.migadu.com (out-209.mta1.migadu.com [95.215.58.209])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5145606A6A0
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 16:11:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5145606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=packett.cool
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=packett.cool
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=packett.cool header.i=@packett.cool header.a=rsa-sha256 header.s=key1 header.b=Ib8oSX8K
X-Envelope-To: linux-arm-msm@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=/Ci4qaFX2oEkARry1MHxSMt1NDozLAoajPJLWVsQkEY=;
 c=simple/simple; d=packett.cool;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796314277; v=1; x=1796919077;
 b=Ib8oSX8KXtkmo2xGx36ANK5I9UpzYAbEX5qiBXpzAEpjAYyCkff+ocq6Lr4L3sfeLVzLxHs6
 varY5pPOQF396n1gmBayeu66PtnCwqMKjA4riVGWju0hcTCarW2+IagxdXWZGVUBBCOe4AMWvpf
 UidkqSQ+Hn8WOqpQkDlk5W/W8pyCZ65YtDfYkGXXcaYgmp3PldgO4VJ1jY7Krydrxv9hnpXobbX
 RO/kOg0o/vekurEtTN9oWUWnwCSBXv+1kk4IoLOibpbJqWwLNDLpIhAW501f0KkV2daO7/+1JrN
 Xkh1LgGG3+HPNPs32UAQiFyUOqHAH0JMHxDFsDrkr0/HQ==
X-Envelope-To: linux-arm-msm@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 5a72d8d72f7c0bba;
	Thu, 03 Dec 2026 16:11:16 +0000
X-Mizu-Trace-ID: 5a72d8d72f7c0bba
X-Migadu-Flow: FLOW_OUT
Date: Thu, 03 Dec 2026 13:11:05 -0300
From: Val Packett <val@packett.cool>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>
CC: =?ISO-8859-1?Q?Barnab=E1s_Cz=E9m=E1n?= <barnabas.czeman@mainlining.org>,
 Michael McAllister <me@michaelmcallister.org>, Kees Cook <kees@kernel.org>,
 Tony Luck <tony.luck@intel.com>,
 "Guilherme G. Piccoli" <gpiccoli@igalia.com>, linux-arm-msm@vger.kernel.org,
 devicetree@vger.kernel.org, phone-devel@vger.kernel.org,
 ~postmarketos/upstreaming@lists.sr.ht, linux-kernel@vger.kernel.org
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH_6/6=5D_arm64=3A_dts=3A_qcom=3A_sm6?=
 =?US-ASCII?Q?115=3A_Add_Motorola_Moto_G9_Power_=28cebu=29?=
User-Agent: Thunderbird for Android
In-Reply-To: <e0be0b6c-6ac8-464e-9556-4505211b3f79@oss.qualcomm.com>
References: <20261109221453.658316-1-val@packett.cool> <20261109221453.658316-7-val@packett.cool> <e0be0b6c-6ac8-464e-9556-4505211b3f79@oss.qualcomm.com>
Message-ID: <3BD05BDF-5985-4A7F-A7B2-3EB1B5244BE0@packett.cool>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: quoted-printable



El 3 de diciembre de 2026 10:52:28=E2=80=AFa=2E=C2=A0m=2E ART, Konrad Dybc=
io <konrad=2Edybcio@oss=2Equalcomm=2Ecom> escribi=C3=B3:
>On 11/9/26 11:14 PM, Val Packett wrote:
>> Add a device tree for the Moto G9 Power with the Tianma display panel
>> based on the Novatek NT36525B DDIC=2E The panel driver will be added
>> and enabled here in separate commits=2E
>>=20
>> Signed-off-by: Val Packett <val@packett=2Ecool>
>> ---
>[=2E=2E=2E]
>
>> +&i2c1 {
>> +	/* awinic,aw99703 backlight @ 36 */
>
>I have no idea if that helps whatshowever but I see there's a
>aw9970*6*=2Ec
>
>Konrad

No, but it works with the submitted but not landed yet series:

<https://lore=2Ekernel=2Eorg/all/CACi=3DOv4qxW_HmgcjRJLg3SWGKd2S+3rcevjpp8=
ELf6z7RBP3qw@mail=2Egmail=2Ecom/>

Apparently there are *two* now, even:

<https://lore=2Ekernel=2Eorg/all/20261202-bl-aw99703-upstr-v2-2-cc41570c04=
04@kemnade=2Einfo/>

Would be nice if any of these landed soon, I could send a v2 with backligh=
t then=2E=2E

Thanks,
~val
