Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797513591;
	b=PyV311h60bn3Y0c479heafefbdFODNoA8TV6YCMIXQyGNXtc4Rl7iYeLKGsz0g2fuRPA
	 u/fxZO8hnP0vYpVTh+EiN1V4QADpA0NNjQhA7DfrcfcFcBeVXocP4m3OnniZP0xos68sa
	 ygvc/kdfgaJ9xSWwx1+f+0wIjtX09c2hSYVIthaO1G3okMk0IvqQxLX7g8bk0x5TpvV2w
	 IAGNdyHaZxHGultat9crieieRyS7Gx3hNQ2mYlI43D2uH5yp/q+TrPJtDc0+KunBgScpE
	 PJmWmBrydRtBGjjvOq/+aAuDZtlJjpfm0sMSQRr9Wf0EbnNgz72i7npuz/N02+gtHaQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797513591;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=uVcJFUAwF8IGOBRt8nD0iXVMTxw7PL48g2zbdsjJn5c=;
	b=KWYHhnCnlczjQiQ2kcy9foDLyI4GX732i7/CcwBX9NtFao1XRVGRQD5RUTuNqMHF+gsy
	 Zf3Wmnaqg+Tn54W3jTHfD4Lhnt6tOOsNwWM6FYBvZPJTFUU52bze0ObsWFVV9vNFpSlid
	 HILdpfjjGSCr6bS8ZuTRXTG7XP1GgidBr+9/njZsgeMSFOejcFvMJUs8gY/5AqRFXofTU
	 qq+VAmc5TvpH5zwIZW/1X/c7OBPwPRV8q4Nexqs1ZjOa1oLOsg5xkhSkE9RMBwXpn2vmm
	 S6JuHfFjf+no5+CUtPVE9rOwykFIAgakcStJBlVN+zN4wR1ObSZtpb+TmiiO0XSyisw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="a8Gc/esU";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.169
Received: from mail-lj1-f169.google.com (mail-lj1-f169.google.com [209.85.208.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42A54606A323
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 13:19:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42A54606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a8Gc/esU
Received: by mail-lj1-f169.google.com with SMTP id 38308e7fff4ca-3b4f6cc712fso6745751fa.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 05:19:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797513589; cv=none;
        d=google.com; s=arc-20260327;
        b=K/ZixShieUlv+i03zJmtXDSw1jGIszj6a2/Ro3Zrw8LbJ1Q3ygtxStwWkpyRc/3eUv
         WhkGV0DWyYqEvxOpmsbXXLCbiY932BFhXU362+uFSh/G5LJQw4jQ/tH4oz+4Bak5GkkQ
         Yn1cEsfc8E8Jz+xpEjbUwM8Wuni5XitiZ73lkIErNQLpvyS9SAfERadqzO21zgcxdhfO
         Lr9jm4TEa40sLy2IlZitbaJ0xCa9S06cXctM/9x0PGEpAC7go5yg1E68/5Iwjc6k4Agb
         TtLkdaURorzaDJga7OdwJpot1pTSv6bK8WPQJbfTkcD935WhBLQkzLObmtKDd7Ra9+2a
         paEw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=uVcJFUAwF8IGOBRt8nD0iXVMTxw7PL48g2zbdsjJn5c=;
        fh=FaTTIk3Pq4gOuDVDb33j71aMSZSO9RAo4et2FnKEXt0=;
        b=oqNTt9l+rE/qAZgIS28KPjG0WGgKldWsOuci+5DHVPeLidVWGBeVBY4ilXtHoP0gzu
         urGgabY+JGxlz+rKckGGy4G2inQJVGKbvuz2unMinePvYQg3z/AnCMXLUUMQssmRr2Ys
         AR+9GW49/dZDp31uTjGbedjrieHIc9g/jmP+o9gzIm4AVZ7k2kzgnh6+qSJkyyR4T3MZ
         CQUgg58pynxqQUguTGvczv/gwLvIqKQn8WCdUdhgCpnIgRPMovBAsGhi6RinF9nX09XL
         dUV85jUyYTzCt0W4edA9Y7QkxBCZhSXDVJIU2BDU/DeQDZOUGAvLvi94+en+jpJa0bTw
         cZvA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797513589; x=1798118389; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uVcJFUAwF8IGOBRt8nD0iXVMTxw7PL48g2zbdsjJn5c=;
        b=a8Gc/esUIEIx0U4iTaHhWOtDBoH7YBwDuaZaSPRJTFrmkn0bB7p1eCx/lL3MBMzHci
         mUpyoWyp8O2tKhd6u4G6ife0UrUMzKxd02lySr6T9BZ6tkPKkBoxTw+UpPTMLUYFu2PN
         izrtGWLdOZKJOVlHWoLXgkm8tIu6X4NDY8+jiCYhODOKPlUqzdp8AMaIgt8XFQgvPaET
         xCHrhx2Nb2CcL2257G31oQC5hmIj/haAMKy/sQVbJTtArAv392RptRrSgI/OYZkPdJ/X
         AVc79SZA9y2xYPXUkmP/DZhmKqxhNw1qsKoPTuntZJIQ57o18bZK/fumhzwmtgbZvjwA
         1KEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797513589; x=1798118389;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=uVcJFUAwF8IGOBRt8nD0iXVMTxw7PL48g2zbdsjJn5c=;
        b=sn/t0c3iREZ/VORCETV8EFCNlf9sRLeMPZPQ5lKOtgK0hK/7AnlbfwYSFERh2xxjMo
         X9tiPIDEhWcN4jvgX5O0O1ciUh7U8iAFE/CexenUdMR6O9KeQLFekmCcq8IlTTkqpE6Y
         7wqpnEdOi4J9RE899Z2K4Wl/55dFoGuJSjnN1ENIRZNK17uEwbc/x6lLLYVe0x8OVwWi
         uhADDWSITh6+lec92nc3/j8Qdq4Up2aEYBC0pt6WeRVeRwamgfasBpQ8xiNEzi7vxrHZ
         WQH2dJwkdDzsNkERdD5edNS3FG842DS60sJspFYf/syA6FgwedXobMMRBu694BkjAuNI
         /bZA==
X-Forwarded-Encrypted: i=1; AL+hErG28hbzFqY6HrjLJHUEmUs5zcyXJagEQTAAdx4WIx/5pIjOydQPU/o4upgw1oGHgA2adRCKvSOOf40SFK9h@vger.kernel.org
X-Gm-Message-State: AB4q+uFd1wA8T2Kof3CtueGn0rMWDlI6B5hF3Y0yXvgx988dGTy2WN1+
	vtbxKztUcZV/NJui0ejcwu37X3R1i+1tV4e0gmQkcMyRedmMqFT+PbjLtUcgLifG7M+l+PdyVtS
	4SWqNA7dVC29sbU+MWz59YWNtAeXZmoM=
X-Gm-Gg: AZFdTZeQ3JCrr8lhie0P1r2eGdKcyHVC4EbA9zxzlGBw1gM0JVppSHOWlmq/WpDrzE8
	tIFCl0iSfovEBXQakWC7UAaZVSDvBAaCBshZbDu2L/etkiAT2L9X6n9edq77eCT99uhdkzei+9h
	cJUJLocdKE9r9GN0ZMPhhcXlJtjtEhuxzncJuxDQatUQ+1iteRoxSNvvlmW/xMNDT/GmoOZZc1s
	djnnWTDVECGk0IQ3V3eRDt8+SaHaORu6TJ2P6+h4GhcxytMeBC364DqvRm0sRQV+sDHq3XypvvE
	gpWIGTRmbSlZYI6TFFCSstQUMkvXOBY/+XXjMa4BPI1PoHcC+9waa+YmQP27+uD7wJjY1OpEUPf
	oqgtUlToR7AhP0VkDvkbDU6c5oivVvtc1PSDv9mUipd/0OzogutACAAb+kucEd53XGaU7iK0CxO
	YfLcJr17YgLwLCEbj+
X-Received: by 2002:a2e:9a10:0:b0:3a6:660d:a83b with SMTP id
 38308e7fff4ca-3bba1b53799mr5051591fa.3.1797513589133; Thu, 17 Dec 2026
 05:19:49 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215-glymur-eud-support-v2-0-74c7dcad717c@oss.qualcomm.com>
 <20261215-glymur-eud-support-v2-2-74c7dcad717c@oss.qualcomm.com>
 <ayPUnHC5uhZCPZ8w@hekasnap.home.hekalab.eu> <e7887b91-4fca-487b-9464-44ffdbf60a67@oss.qualcomm.com>
In-Reply-To: <e7887b91-4fca-487b-9464-44ffdbf60a67@oss.qualcomm.com>
From: Troels Vognbjerg <hekatombe@gmail.com>
Date: Thu, 17 Dec 2026 14:19:37 +0100
X-Gm-Features: Aa3M54qcPZQlWGdb6H92rSJI4VEBHjGC3mtBPwZ0zpyAJEHqH8TkCNbWDMywuhY
Message-ID: <CAPMyOuC6brC=V81oMbLorKMOYR73F3nT-phc41sWePsnkKmqTQ@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] arm64: dts: qcom: glymur: Add EUD node and route
 USB connector through it
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>, 
	Souradeep Chowdhury <quic_schowdhu@quicinc.com>, Bjorn Andersson <andersson@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Elson Serrao <elson.serrao@oss.qualcomm.com>, 
	Pankaj Patil <pankaj.patil@oss.qualcomm.com>, Sibi Sankar <sibi.sankar@oss.qualcomm.com>, 
	linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Thu, 17 Dec 2026 at 14:02, Konrad Dybcio
<konrad.dybcio@oss.qualcomm.com> wrote:
>
> On 12/17/26 1:45 PM, Troels Vognbjerg wrote:
> > On Tue, Dec 15, 2026 at 23:07:47 -0800, Gopikrishna Garmidi wrote:
> >> Glymur has an Embedded USB Debugger connected to the primary high-speed
> >> UTMI path, allowing the SoC to be debugged over USB.
> >>
> >> Add the EUD node with its register regions and PDC interrupt, and
> >> describe its connection to the usb_0 DWC3 high-speed endpoint as a USB
> >> role switch. Keep the node disabled by default, because the driver fails
> >> to probe when the usb_0 controller is disabled, as on the QCBs.
>
> [...]
>
> >
> > Have you confirmed it working on either of those platforms?
> >
> > I'm asking because I get -EINVAL (-22) when attempting to enable
> > EUD on the ASUS Zenbook A16 (UX3607OA, BIOS 312).
> >
> > Kernel messages:
> > [  898.047207] qcom_eud fd0000.eud: failed to enable EUD for role device: -22
> > [  898.047234] ucsi_glink.pmic_glink_ucsi pmic_glink.ucsi.0: con:1: failed to set usb role:2
> > [  898.047376] qcom_eud fd0000.eud: failed to enable EUD for role device: -22
> > [  898.047384] ucsi_glink.pmic_glink_ucsi pmic_glink.ucsi.0: con:1: failed to set usb role:2
> >
> > I tested with both a USB-C (A16 side) to USB type A as well as a USB-C to USB-C kabel.
>
> That's expected, you need a debug-enabled device (i.e. either a
> prototype or one loaded with a vendor-signed debug policy) to
> enable EUD
>
> Konrad
Makes sense. I suspected the reason was something like that.
Thank you for your quick reply.

PS. sorry for resending this mail, but last time  I hit "reply" rather
than "reply all"

-- 
Troels Vognbjerg
