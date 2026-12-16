Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423980;
	b=NA1Hal9E2ZdmvO1SmTLMOI8Rseq133TWiy5fqqaUVNwNJ7RuvAO+3WvSTiuh6uBHmUVU
	 SBj5Xa+8iJDhTefOgHj4fKvBZwu1KWZd6LXykfxy8hHmhyQxbvJc1ritcnWDcTpb2fhlx
	 W7gm00/2VFd1oNpePyuXz/KNU5b1PqbUlJuLH/6XNKt1HU9Nrog3oaZx9EdjGslqtTjsO
	 T6KxLm45JH43Sk71ImS7X+/XyuC1AZgHhNXxOnbIou7eRO2UvRhuIJWoxIx8XNzpkDBVa
	 gW9TrLqmFAqkCNFeYjCNtqzZsB75Bt0yPocqDa5RjwqmO3upKYkRw8A4dGCswoUTOfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423980;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=LwehvgewRZ7cZ+32SBdkf6nA7g1Tj5cdMtsiMEg7rko=;
	b=DnVeSxW3lXAhRUQQO+nZEBCn7kGDj3PkaUISNONUXU/7RLMZV6I80zu2MxYj7udTOvTc
	 9cz6IQhhoCZvk5S5xuWngGV4LNp+ITX8VA/WdfNz5Maxq8f+tU6FeHT4wPFeaH6sLeESD
	 /WRTN0fwQ9qPLca6sjtko0lFnI6WpPrniBiMDXcV4iw2lSCYUda1NJBtodGHXzOx4TFSW
	 HhdTfmKwkKHPeAfwSgb3RB4aiCoEdJqa5LoPvJYQyfjOxVOMyA4ZKnpkefDns4v2dL/Ae
	 nHU63RuGyZEI1VQRUYjVe4bYwuNT0LNKHAegY80/TQBcD1gEdVsUaaZIx5kQRL1CKpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FFqVuLPv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MMTVd8wX;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71B56606A31D
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 12:26:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71B56606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FFqVuLPv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MMTVd8wX
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBb0Pg102114
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 12:26:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	LwehvgewRZ7cZ+32SBdkf6nA7g1Tj5cdMtsiMEg7rko=; b=FFqVuLPvOxZSJQHe
	ww6YiXp1uR2hRHXkrM1nnUGybhYiTVoHgkdskH3mhep8S2FNpO1SBtWCRqMMeRDg
	fK0ZxWeuQ6A3ooO9Cf2A4RD9mdu706SOPVHkXz0hSQMKMvQ8NfQP/mNpk1IjZNCr
	/E6faInnHKtIV7lRuuZgQoyggeC07WgRb7ZPeM22b9PuLCsG02IK8KkcsIgLxBa9
	/o9R5NvQBuxaQfVOsWjgG8LD/92yXgn9KlnbS5yhEAJCcxGVAxd+aCaJw7txoFyF
	TRlVj7IyPwecydEhTXfhntq/lcoF6Z7F6gH574a7itw1NcjUWCvYbPDC/tvWSurX
	BePGJg==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkscsrb7w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 12:26:19 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b8b92e8480so2533241a91.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 04:26:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797423979; x=1798028779; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LwehvgewRZ7cZ+32SBdkf6nA7g1Tj5cdMtsiMEg7rko=;
        b=MMTVd8wXmKnlu+pJZuDVni4GwSExa4FyuGFuPNz+SQyBreD1NSWymz/yFhN8S6A8HS
         NIYSh4CPIVj4uP87W9lGSV8QJJ8Yt280ytyYObcbVGhSJjjHeGd6ppcAimbYzfp8CDy7
         EdhQVU1ZpdCE/Y9L1leIBmhd5mPOIR9OZB8bQ6gixOVzb1GmCAohhDzdwI/aJ3XHkjs0
         bze5t6Fp8nJvhzQbMPg1O2xYlK0ZxU7VDIZyh2C6Q5/R6zOwDB5vbUfi+YGrk58ymCr3
         i0+SsFFl70Ypu3BcEzlBKSuEH608tn70lZyV3iYKVt7TBEedMtr/8cF3kVXu/ISgV6JH
         hXYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797423979; x=1798028779;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LwehvgewRZ7cZ+32SBdkf6nA7g1Tj5cdMtsiMEg7rko=;
        b=RLmPArO8urqvSqpWKvbsfbGp0pH1IEo6+f5svpyfR7Zg3TxmohasMQScWoy4RFjb0I
         xuAyvF9L8vPSJHo1zK3vStyot46B5+meoyWUyn83oCvcJBDsuTEGNEeGTMNElwzEWaoj
         uQhzEwn8V4vPzAj4d/p3zYRuV9y52qaLuF2kGG5Nn90Je0XJqr+WQiZOA81ppj6TKwx3
         eDl5xCwOjVGoG6iFjocd9zRuV4rw3RzF/5ENfEUv4s8a3jHazjwrJ4fO7ORQaVjvGUp1
         Hm+AP6zyBo46da6m2y45oEOQosHOqzv15IYM1z7uCJTaM/1xP/4SCez1+TB9AlPWMe+o
         TogA==
X-Forwarded-Encrypted: i=1; AL+hErHVLT6dcP32xIwO2Y9W+qZF+thpazQxNPf6lHWy2fWIHhVzsipIrGmL+Z2uo2B+xlVyBPUxAsM9NOr4rr2/@vger.kernel.org
X-Gm-Message-State: AB4q+uEfb5cejm+ze46TmJ21OrIKTNhscpoGSAg6tMMmR1EN/tROcCCz
	RseDD/DRX/QMvwfiKDF0hSeufKWRnjWBbm2gvLC6TNxh7NAs3XxcQHk1KhcOE1W+aVrwVM8vrLb
	mddAQad62pbLPZJeqC9Vr2unLoeELAaiFrwCgrwVeQdO4ZjzGy5ciPY12C+FOcw/d9bRg
X-Gm-Gg: AZFdTZfycS/ldX0y8JLNcBRvtMtR/IupQtPf01be+hxVaPntZ7sLGUmSduoIk9OovnD
	RDChgxA6bPmj3Oo6KqSjrXgISPruMaYta2cbZSYqmrZSh2pcl8l/jWXr31pTzZntiBywDb2/Npw
	0+txbruDszh6k6soM687oi5j7kMfPBjx036y1sLBRIbju3MuaGIffGJC8td9zqWnuxvVPIR+0pJ
	Udww9R/MB7lAKTmz03XsV0RJbCeFrigr2FuVBr8j83VkTyFYIFXDwkzLjAWBkqQGSr6ra0t5w2w
	29Vsmyg03pfPl1VgI6qjNvR0l3txcil/eGUYY+2potuQd0+3saLepDZ/xjLGD/RjJxR1niDE9fC
	iYDSQyM5v/EwopZpXrr1hYxnmDRA8T7gJWGWqt1hqvOdU948j22MtdFo1aFW/RmjO1l2+YXDXaJ
	3BT6gvkIlkEhalZRc=
X-Received: by 2002:a17:90b:4c8d:b0:3b9:592c:38f1 with SMTP id 98e67ed59e1d1-3b9592c39acmr521527a91.44.1797423978837;
        Wed, 16 Dec 2026 04:26:18 -0800 (PST)
X-Received: by 2002:a17:90b:4c8d:b0:3b9:592c:38f1 with SMTP id 98e67ed59e1d1-3b9592c39acmr521492a91.44.1797423978322;
        Wed, 16 Dec 2026 04:26:18 -0800 (PST)
Received: from hu-imrashai-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b935319f81sm10253467a91.16.2026.12.16.04.26.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 04:26:17 -0800 (PST)
From: Imran Shaik <imran.shaik@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 17:55:40 +0530
Subject: [PATCH v3 05/10] arm64: defconfig: Enable Qualcomm TSC driver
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-tscss-v3-5-28cc093b4321@oss.qualcomm.com>
References: <20261216-tscss-v3-0-28cc093b4321@oss.qualcomm.com>
In-Reply-To: <20261216-tscss-v3-0-28cc093b4321@oss.qualcomm.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Eric Dumazet <edumazet@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Eric Dumazet <edumazet@kernel.org>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
        Imran Shaik <imran.shaik@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Authority-Analysis: v=2.4 cv=K4+3jCWI c=1 sm=1 tr=0 ts=6b22836b cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=VwNPhHur-d9dQeroUnUA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-GUID: YrHOwaiyAOwt2UXPBq4dwRXFH7R-pK7J
X-Proofpoint-ORIG-GUID: YrHOwaiyAOwt2UXPBq4dwRXFH7R-pK7J
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0OSBTYWx0ZWRfX81LFHAxIMxDI
 5r92sv3n9g+xcQz1asoNRDNoWnzFff1CTxzK07DmfoViHLKNfRchPio44iSqW/d+Mqtv8p+Q20k
 asC+9urlatkyfdoVDWp7vcSHZGZxxEdGQci7JkWBuuoxQZYQwcTlBaoMKrMHnnIKKkJDLXftuG6
 s3q5gmgmsteqcbRJ8F1Vso2/jt26t3DU8D65qYGMIIS5rswV2nF82shEC8hMZZQ7s1znPOrSZIG
 rbfuTiEyMLRUtG8b4pyfqJvSwg659dbVoa00xrgj7ODJEHm1pgnDj6WjnoVDnljRVmKSecPjN3+
 EXP7bf0rgLrEpTj/wJ3mnUXhdfji/rvjAhcmxosOqyiy/kJOpZlHKHSn7vvOlVeUWtO5VJzBPF8
 uweTfRRNEhLbOdo05HR3vOv7LXjhFKeMxQ4cLIGpsvoh0QWeNrAkoM44bR0Ak0nQ+72weNprU/J
 Ne4ee5LEam0I53ELHwA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0OSBTYWx0ZWRfX3y2+s53tZznW
 0N3N6JN+yTT7ePC3E5JE2SKTjKA+0aa9moRjI65ReMPJTAUB/iW2Zle9/yZCoslv7T+SGPSly+E
 Q0cbzBHU23QgDQZyalvz6eYXBviiivQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 suspectscore=0 phishscore=0 clxscore=1015
 bulkscore=0 malwarescore=0 lowpriorityscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160049

Enable PTP_QCOM_TSC as a module to support the Timestamp Counter (TSC)
synchronization functionality on Qualcomm Lemans, Monaco and QDU1000
platforms.

Signed-off-by: Imran Shaik <imran.shaik@oss.qualcomm.com>
---
 arch/arm64/configs/defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index b1d57aa26cff..28a9dfde1a68 100644
--- a/arch/arm64/configs/defconfig
+++ b/arch/arm64/configs/defconfig
@@ -691,6 +691,7 @@ CONFIG_SPI_SPIDEV=m
 CONFIG_SPMI=y
 CONFIG_SPMI_APPLE=m
 CONFIG_SPMI_MTK_PMIF=m
+CONFIG_PTP_QCOM_TSC=m
 CONFIG_PINCTRL_APPLE_GPIO=m
 CONFIG_PINCTRL_DA9062=m
 CONFIG_PINCTRL_MAX77620=y

-- 
2.34.1

