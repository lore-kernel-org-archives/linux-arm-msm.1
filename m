Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797097551;
	b=X4JblcPMRVyWW/Qg4zTI3BJw4ZeE3v0kaGR78r+lE02TKWseAsc7zqsBQhLxEv4EtWnr
	 k3ANI0tUCVXOtqn0wFn1Yi0pqYIqETdgiw5mEnMXYOZfqj7wedwh2MDt3saZSurTD/gPJ
	 0oxAkms7rRlmL9pW1bb5lS63w89nxoqZtX8U78OQ3bFWkShhvPqUB4aOSPm/Ls7NrRWSp
	 l8hhIjt764PAlhPli3yhx+MpRSoNAafIeOGOXASEjNeygAoQ6t3Drwu19l4rgEisxwod9
	 1sOoGTL+27GsCg644B2lh/g4dRYGcvJeVPJlSP7htB5du3rp9an+GrIC6zj3fPfKUxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797097551;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:In-Reply-To:References:Date:Message-ID:Content-Type:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=SKzdUEok92ZKhouE8zhKtNoZglyXTqgNbOH9UUH9+CU=;
	b=pleViPxSCJaKdnr9r1+6N8WmG8D0s/ycRoPYR39EQ2Hx+3+JE2QBPN91vJJ25jNmmhR1
	 0gxqcyuPl7RSZvPDUMlG1Io0y/ErUxYJqpQTHEv/R1eSX79m+37ztOsuL4rHem8q0M7Pf
	 qYI7K820brPjq+AhTtOhXzvgRSwn5mt+apKfbN638Aam3ek9cUVApi3XXJEcefVD0RC5N
	 1nihDc5SEXtuEVaU6dzOg0JJORXJC8gj34ASap0Kjqn5qJxKC3PcCUffU9mgODR6UJ/Zy
	 ote0kbpqHXMnwlaWEeHXbKrg6PqxAKPXuFYx8cg4pKccU6vW8mqWrhSrzt6BzO+XYng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=G98nrt4V;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y2WCtjvj;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24201606A33A
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 17:45:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24201606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=G98nrt4V;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y2WCtjvj
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BC58lBH3030682
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 17:45:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:references
	:subject:to; s=qcppdkim1; bh=SKzdUEok92ZKhouE8zhKtNoZglyXTqgNbOH
	9UUH9+CU=; b=G98nrt4VAsNXUmHjp7cx5WZh5cK2lGMHNXwJUo7O2XfCr9ww+wH
	98ZyNarvj5IY+rklbKiYPdOO0vb8uwJIf9ZWfKsnho6NJWEWmOfyZJ5kiWxHpeuk
	B/V2ddbV4KIi25m4xH5R0dD1fbg1qH4YAwMEuH+p5wo1z8omcOHxGOpCrbXY8Shp
	HQFG/z6SIow205W4ATEaHD74aKDmMY19m2uPRGBP/0gwGo1TWmRJKgVvJ/PqNxX0
	WkvKu4EpUIA9Au0YQMOdjuMnzIdzK3OUm7Ao9CJwza811AcScjyXLpOv4anlFRgH
	EEbESB1SeoJcX/VT871/9oVosAh2SW1T0fA==
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com [209.85.128.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgykv9629-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 17:45:50 +0000 (GMT)
Received: by mail-yw1-f197.google.com with SMTP id 00721157ae682-8b2fb1f981fso28509057b3.0
        for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 09:45:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797097549; x=1797702349; darn=vger.kernel.org;
        h=content-type:message-id:date:references:in-reply-to:subject:cc:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SKzdUEok92ZKhouE8zhKtNoZglyXTqgNbOH9UUH9+CU=;
        b=Y2WCtjvjrNjyyDF39CdHikCvpBqcJ0UR+Wxt9zFWjIWlWeBLBNZ9L4LU7o2TYSs1Fn
         ds3IOuSOuxlSk4DJsMgeAA938LPlOa+Ur2cRJsxDMH9Te6rFfkDxj+FYjUhMPaMRRGaP
         nOKMV5UH2yyX+sifGtf351/op354Mwobu6DMufAPwUCFHPYdaeYafkxMrbc59cB0Gqdi
         so0pM34dpp5x/ZI4pBsh5ymfDVgxS8u13gC2MghiUDU2Auqls30UPTNt2xFekh4AAgYc
         aruCugg9UUHUH88yOQaI/9iI0KYyAFbMkVtxnarPblv/xzmk0K9pB/V6H+ZQrCMc/mCo
         TBBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797097549; x=1797702349;
        h=content-type:message-id:date:references:in-reply-to:subject:cc:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=SKzdUEok92ZKhouE8zhKtNoZglyXTqgNbOH9UUH9+CU=;
        b=XsCymJ/dmmGTjlVagXN8D1E75n1A2qSuTkOFdWNU5nA3NeioivAbEhw4vq+7AMgKxk
         C24Sa2V1VG8bJHGx8etbKW0nZiyS54o46347gWFr/KMcfyqwINSMp+/17yqJqAuQM1ZZ
         Ox7e7eK/UNplOtkQJMxaxOTmWP6dklGH/uVd77c8CtmVTurHflqKR6CMtQ4O5nvy4ZpN
         gMiKsLmFoCLvV/UTbHdQptvJNIpnTJ0TqArMgxCFLSQD5s3xR9dNGQW23OZzhL8gbM6s
         WbQeGTLzrc8IyoR27+iHFl6QFhwtPJFf2WQeCzCVDLhIHY0tdhDBTzF3+hk22+Ov42mN
         3DNg==
X-Forwarded-Encrypted: i=1; AL+hErF6rqEi/gixDnnlXiP43//+DMInFOtFMiBUAlN53MhuW5rvQ5Rg3VAmU/hNH4j73xwCZmoEMWgoWjLqalvE@vger.kernel.org
X-Gm-Message-State: AB4q+uGMzVNZzGTey52zFY3If2hApWx3Ts7XPTUSpkFBZLfrnrJ84sCg
	nXP1NMsQq4saCkjrxkvueZ7QZppdwWeb5hPqMK5ZGiRuyVzWA7mFjkDz8bW0JhRipLWKwhrKu0I
	ckDpGpP1ao9Z07OdpRYpwsHSPe3gVKqAlsIh9TVFz6jbq9NU+zfaeYoMRltjNG11adAiO
X-Gm-Gg: AZFdTZdhWolFjopEmI2IJPGziHT3dPGzrzantQl8uinl6kIkH9VT56W1GuTvXAB3E4e
	z6jVh1R0UqmHrYMOjkHmcd05OsoaK5SonWPbz9KmC53V3dcWhWNzTXp5MuIO4naR7tUygOqh6Mb
	cTnEdoI/pTnPpoU22lOLH4lAIbYaaZmIbzDGWhwj2MH2r2NmBA4FDmLcyKyzUXs6HELXwV0+GiO
	w3xRFNUXAPwqSP8Nhd6VRFKD1TuyzuxABxDDQkffNzoU5bkFvl8dK8lFJPACTAwGMq9is2LpjhK
	wpbacksYqgGWCHSkFyTAmexfGcKKsnn+5t1H8102jssHVv9IPj3gp50EYkyutb/Y8+PrtT1FnSl
	WunQmXiZpcNMilRAPpJjB+l4F0MLQmgA0u5UEuDuX8IqCDBiL/brnaNKIeZxRi+eHHaQqf2wMMY
	ABoqdtRqj99F90Pn4k5H1T6N9AbcWYazriUPHPowOgCyeT
X-Received: by 2002:a05:690c:7488:b0:8b4:cc2c:9094 with SMTP id 00721157ae682-8b777466fa3mr6427777b3.19.1797097549046;
        Sat, 12 Dec 2026 09:45:49 -0800 (PST)
X-Received: by 2002:a05:690c:7488:b0:8b4:cc2c:9094 with SMTP id 00721157ae682-8b777466fa3mr6427657b3.19.1797097548501;
        Sat, 12 Dec 2026 09:45:48 -0800 (PST)
Received: from x2e.localdomain (108-208-224-205.lightspeed.gnbonc.sbcglobal.net. [108.208.224.205])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b77b7fac42sm3616127b3.7.2026.12.12.09.45.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 09:45:47 -0800 (PST)
From: Tyler Baker <tyler.baker@oss.qualcomm.com>
To: Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-sound@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH v1 5/8] arm64: dts: qcom: hawi-mtp: enable audio playback and capture
In-Reply-To: <20260923084627.748920-6-prasad.kumpatla@oss.qualcomm.com>
References: <20260923084627.748920-1-prasad.kumpatla@oss.qualcomm.com> <20260923084627.748920-6-prasad.kumpatla@oss.qualcomm.com>
Date: Sat, 12 Dec 2026 17:45:47 -0000
Message-ID: <179709754712.1586321.16604995993781061279@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA3MCBTYWx0ZWRfX2431mjr3zctC
 VAni0DyVDsg7AYCiYv0yVw4mhNAE3y/hNOn7ynW4IedfXOagEf3WMVsf+gLTP9cnkOMD0dTA1cz
 C8AihvJvthMhswAVlub0h9O3aIU90q8=
X-Authority-Analysis: v=2.4 cv=c/8+0h9l c=1 sm=1 tr=0 ts=6b1d884e cx=c_pps
 a=0mLRTIufkjop4KoA/9S1MA==:117 a=PFxtTy0squD/fJwW5Be2sw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=sOnDfXEmMANyBQqeG2kA:9 a=QEXdDO2ut3YA:10
 a=WgItmB6HBUc_1uVUp3mg:22
X-Proofpoint-ORIG-GUID: UQgsCJat0oJz4i6Ef09jWK73Mc83Zfqk
X-Proofpoint-GUID: UQgsCJat0oJz4i6Ef09jWK73Mc83Zfqk
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA3MCBTYWx0ZWRfX+zzAFA+W+nI+
 ALHYEaHmPQcLqwW7KBldIYB1iwQ8yVg2i6wcF82UAYiMMcu5HzmDOoucmqRfJa7FjgRO9FOv6gC
 Zvmo8VmBzIGmKbTuAfNEC0Z8x4UNZkSSLGYGVhDUCNRVWJy/XDYbpXyrEUmfbcSKV1fpeiPgPgt
 cWkIfpU0kqVhjP4d9031x1saGIa6RbRGaoA7JinDGq2AeGysIdP2GiXgQiS1FdcYcx5QcR+nSjY
 LJzqDyM6j3ER/SwKrCfNVzSWAsnjM7is0hwgnuvoUcrZ5OVi2tGEmuguFz5JfM9pE4GnxIAboHh
 dEj4hpu6WTdKEL5KFQyX4NU5NMyqeuVHrbQtmEtjA39afJUk3e6xh8mpFG6npML3eOhh9vhWeey
 hmwp7Rpu4+yRPVYMQahAT6k7tPSlbLNy5fMDQyjq8nGCxsEOTYCLTrq86pmLpF6Zey6m4tzYdCU
 YuQ7x6tl82G018hkr/A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 lowpriorityscore=0 bulkscore=0 spamscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120070
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list

Tested-by: Tyler Baker <tyler.baker@oss.qualcomm.com>
