Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796635317;
	b=XN8sQdQaaB15uKesNBI8Jvc201C5czN5L/drsTARmJQn/3qZCKWoN4RbxB7pR60nuUij
	 g2J1BLCvKekBHcnPuWf0bCMTf9UiLj7iruuFwJRuH1IINkGxUCvhdEXNbTQqaasfMUS/h
	 vb/mvz6wwZ/Vv9hvQx2jXjivLkvLhleTQwJlJHBfc6jtuFdN8JJyerR593jM7T99TEc+C
	 xKYZrr9ksUQRm3tlhYeLGdII3Tm3Wz4gyMgrJws0xLcyma5gBG+Lkf/1I98j7cc3fxhfG
	 AUM/o1rDjR/fAyKj7AryXxRywBWLTJSmIWNOgFrp4kLfGVZ+5yk9r0adQATURmBxFuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796635317;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rCjpnHYvRZWCiDlWvx/YluEddaiv6jra27KNabJ8+m0=;
	b=nI/o6cKG7gN9R9thBo4mIUz59lwT/jGkKnXhPTnGc1eca+2Y9G9w16N/C/D64LOyshak
	 2358b6OoWudLMMPfOFpanyEXDx7kBGNLkRJk6nJK9z2lK6Z+UzFC7xD/4O7YoTzOyHDQs
	 /xaI49i+/cnJFeGQ3os6BGBcHf3+3rVJVtTcfeG3ngzZzsJ3/ZaZzp1StGedHYaoPUIZ0
	 io8fqszM0VnKvBUkuI8pvD4AH4Hv3uTAaw5nIww7vO9vxxPsmBWmG97oc3wjYs8XyycQT
	 WQ/EIxcEKq4gKnDJ5q55tCHfzOMyMOl77A74/Ra4Y+5SU53plnL4RmTCOUd1WJ9gT3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jjrNvWED;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bxDjXplB;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1367606A31F
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 09:21:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1367606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jjrNvWED;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bxDjXplB
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76juRf2321784
	for <linux-arm-msm@vger.kernel.org>; Mon, 7 Dec 2026 09:21:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	rCjpnHYvRZWCiDlWvx/YluEddaiv6jra27KNabJ8+m0=; b=jjrNvWEDPZBn+IOH
	GzRJ/6wag4lJvzCigAPLRp+kSR3euyMzFFcHhEiyFqfjhPtenHNgphIe+cth1Azd
	P9QlSx7wSRycZjv8N+YjuYB43rSBvHtYx8uVsK92V6JK9G8orYvB2Bt7YkgVcChS
	MlWurP45vA4SRUff0XlC87OY9ak+qGMr/O1Kj852NgpzCoA5fRhBWOdifv1/saZS
	Bufjin4w1JIjUk/cGJJdnBJBO5Dzl0aFuKIsaZFGSeoxGNSTNGgmqMlOAlsHbtMB
	DgJDJUwxgr2Adjj69se6+lGwtW+x9l2sxXEfNHCSwVVaC/sJGUPRP5E9RSfmOi03
	f1t/kw==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbjs6qfh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 09:21:56 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7d2ecff433dso2668172137.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 01:21:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796635315; x=1797240115; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rCjpnHYvRZWCiDlWvx/YluEddaiv6jra27KNabJ8+m0=;
        b=bxDjXplB7bdRz4iOMngiPy+j3Gcf0UGsuPJkvY0gAM+Fc115b5kp3gSqXzeqfPYw1H
         vuoQhumHomWaZFu1A0X8yHCy993GI8Zm6haWbcfl4kRzZ7SW2/VW/KOQ82O9hZIxSGEV
         jMoLZ9fHrC2Js5D39xY3Nhim1Eq1Yf+SDHvHAqNYaYXJFAbVv4G5779dTrBVI5NFXlyx
         OXS/4ZjT9yxZ0ic+NbvlVVxmTIfGwluZvJYqL92husuYaCsC0S8N1j2FjdMOR5SuxMLD
         lxmtx888lbDtB2yTYlf9r6pyofncdM8lLBr86BDu0+zKX8d9DV7d/Ol7zJL5HLpU5zH8
         Np0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796635315; x=1797240115;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rCjpnHYvRZWCiDlWvx/YluEddaiv6jra27KNabJ8+m0=;
        b=YL05Vu9ddX+0iocUQaNUbDcPAiO0FjUu4KhvYB1Mn8NzVe5pUFvKTIgBlcgPXmwoFx
         77nhA/ouhjhU1s5dtI+223szAk1ddB/Qn7UoKksu08uWWf4wB067pdLhY8hyvvbEIJI4
         Nde1nU7SHyoYGa+X+Z+U3SZ6XddhFAjnFF/CaYaqk8ldnIQyY2nEItaoHmemPUS1w8Rf
         Jf7xu1N4THBAX0uoQ2UFgTL36KLq4PUDW46iAdTMF7/0K5pkftyT0s86lk2NaI0jUUSn
         u/akrNERev9Yjg4eB4mXctBuUSJHyiqvmTNRMJiEJT1SbegS14TiBe3T3dVrM3XegyFG
         NiIA==
X-Forwarded-Encrypted: i=1; AL+hErGQE2jlqzfTRlR6bfhyPkwYxZ/ee98dfEXlaU3tsqdXsFIqAqUVHVBsZiYNZYnCgG2QeAtCXfEAIXuhdNI9@vger.kernel.org
X-Gm-Message-State: AB4q+uHlLlKp3llroL3jgWIxu/26SZwd/JYD4Z7pXwtiqh06ASeDXgTm
	MzKTS4pjti8a4sf6KkiHiiFvbIDNYnrKzRWNa+ZH8KZreOZIHPKnU482P0+OgOELwKITFvgtji4
	dizyLouO+TmG4jR6Rzo1SNyfhJdXS3obKeeU8To8yo8//Odfdy+rztWd2lzeJMXOVyo9p
X-Gm-Gg: AZFdTZe2qRUnHq7pmc3cXiYGdRBLY+dAcTMHQCsOZlQXgu9yZ3dcmq/RZRPwJ7bbtYd
	+zvC5AF5rwkIikn4srrhMtW6XcpdPO1+1i4XOiha9YBP8PB/Km7M2tlCALO/deuJLiSK/hLG+Pa
	vOmaptoPlLVIqR+8YZt1Jy6mGHKcZRJag6WSgBuyQaAb2OJKPuoKelExG87pa39mdJe9BCMNtkA
	7uJC6BtVvUfPUXsZfv07wrbn2Aj2iz6BS5Aj4dvTc7PKTGB4xb81tLGV0nkwzYq3HFjdBN0shyL
	9Ps5xyuQcbh8y/idSQBjsALMQQMzMztlJNRgjJbh/6bcmmZkDzTZ4HcFDJpeEXxXK7vupuK9dm9
	d5KoY23I94Vq5/Om8kkY3bdFLa8s8axOAyXDCRcPIM4A0xg4br422gNqK+kRDkUTocFFI2BDdtl
	cP
X-Received: by 2002:a05:6102:2912:b0:7db:1ccc:42dd with SMTP id ada2fe7eead31-7db1ccc451amr2178789137.4.1796635315059;
        Mon, 07 Dec 2026 01:21:55 -0800 (PST)
X-Received: by 2002:a05:6102:2912:b0:7db:1ccc:42dd with SMTP id ada2fe7eead31-7db1ccc451amr2178770137.4.1796635314624;
        Mon, 07 Dec 2026 01:21:54 -0800 (PST)
Received: from brgl-qcom.home ([2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17302b0c9sm21749104f8f.28.2026.12.07.01.21.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 01:21:53 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Yadu M G <yadu.mg@oss.qualcomm.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Subject: Re: [PATCH v2 0/2] pinctrl: qcom: Add Seca TLMM support
Date: Mon,  7 Dec 2026 10:21:52 +0100
Message-ID: <179663531011.10593.13849719568034182388.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796221003.git.yadu.mg@oss.qualcomm.com>
References: <cover.1796221003.git.yadu.mg@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyNyBTYWx0ZWRfX27mrHm2eRqcC
 V5N58k37jNMqN7+Mxterke85QhMTflfye6gUq2dM8/clTapTcKVc9X6NuG4qrStaIrDnUaxQ11j
 fTpsMX34oXs0/vALnQgKIglTykAm8b4efMAuRlDRWqthQ7SvootYE/z1zH/XLvGaGvUHkfRbfZz
 Ffja8ydvzbHwDqI9Dw4qIdMScz8ZPg3jvEgpNppkf65HXpS2h1qhNQ6W0LT2Z7FFDZJmAxgW2XG
 da53DWeWwWZvCeOAX4KSZLNLPe631xouRNU96y9+ivp6WI3HhtEU56zn2S5shaE+pWE2RylwugS
 XZa96j5+e05U875W1iO62p6gm2BU7fDGHEyaTPKs14odyO0OBjoOf227C2vbtO9AOp898KcXb4l
 8q8Jq+Ax8/09YCDqR6EBWt78dKR2yQn5RdeKNDZAUFo/Gud+3tU+e+G4Ds3dUqI71rZmRi6BZb5
 zP2W3BDLRb7cv6jG3Qg==
X-Authority-Analysis: v=2.4 cv=OqzaWC/t c=1 sm=1 tr=0 ts=6b167ab4 cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=BIhyI4_w3YRYnsbcZNMA:9 a=QEXdDO2ut3YA:10
 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyNyBTYWx0ZWRfXzPQPpEjYm2jn
 n9f25CPKUhkNSgCe4KUWmidA7+R26fp8vy7g+N7QEvN7yZntpsi6QJox//Zr7WTWGYr7S5OFeGv
 WcJkUFACNJftttKjzqvhzFJOIoyhldw=
X-Proofpoint-ORIG-GUID: CAaQ7xGS7oMoP-puJnWmqIU7ywZxBxnz
X-Proofpoint-GUID: CAaQ7xGS7oMoP-puJnWmqIU7ywZxBxnz
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 suspectscore=0 lowpriorityscore=0
 spamscore=0 clxscore=1015 bulkscore=0 phishscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070027


On Wed, 02 Dec 2026 19:46:41 +0530, Yadu M G wrote:
> Seca is a Qualcomm automotive SoC. On its SecaAU variant, resources of
> several peripherals (clocks, regulators, PHYs, resets) are managed by
> firmware and exposed to Linux over SCMI. Those firmware-managed
> controllers use qcom,secaau-* compatibles, while blocks managed by
> Linux use qcom,seca-*.
> 
> Add the TLMM pin controller binding and driver for Seca.
> 
> [...]

Applied, thanks!

[1/2] dt-bindings: pinctrl: qcom: Add Seca TLMM
      https://git.kernel.org/brgl/c/9fbcd0737373a0b1d4700afec59df4cc2cced4fb
[2/2] pinctrl: qcom: Add Seca pinctrl driver
      https://git.kernel.org/brgl/c/95590e651be665339592e019114261b22650a904

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
