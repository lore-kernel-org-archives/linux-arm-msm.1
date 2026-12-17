Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797501895;
	b=cH7dJ2tD6uN1ekZ0wAkoWWWp5xcHazOs8GZ2eqwPT2VP6+qLX7fsWWkd9rilyLcNBFdj
	 Hsh3J+Q3Tqsp79JMSBD+24DCddEOWEfepbINbOL1ee2RuLy4m7PbmIVX7T5yI5ziC++qj
	 XWNg3eWp5u3tI2x6U4bVKRTrfHulp0v9fpZW3sprPIcJqm0MYOb5JGFfkmhFj7vtPnWDM
	 ZLN5whi82iWzDrs+7f5610xgD7QGqs0SZj7Idsl9QQx0VemMHpm04xoDyblouojfsyCee
	 o3oCMf4hagrismAUnLukiZI6iXzo2D5nh0LVjQA6ouQOHB6Oiv1AwWZQdavA9+sjNUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501895;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=U7+NZXfWPevYDjcUT8RGt4I898OgTrrPFlapVA3C0HI=;
	b=Oadao63jmAqRy9aJSem0xl9qpWkW+UspP3bJbODo3zbcUGnuDAVTJA1LJWQXDPKVXoDJ
	 BS87d9Xl8JuEyico7lJCl42NrmIwYHWXk6yFv/LAHy/nQGRoNSdq3/jb1z4woHcRXjMwV
	 xq+EEiXrNmHa/UYwM28MK7khOzBZVnr7QP780cvGTH/H1kmc9+JYJjczrjHORECRM19C/
	 XZh0YQ3V5xePJPV4LlhG5xUpmZoLUQQNGfDYrHTtEr4UtHJK5fEwg+VZcVnz4pPrMY89b
	 ctRCPjLZ9RtLEFpTRcfXMkeVTGoMQgBLIJRGP6rO4dAfwrcTCVRO5v7BBLFp7nn2i5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NZr9aTRX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h0m21jMC;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34E72606A332
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 10:04:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34E72606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NZr9aTRX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h0m21jMC
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7cDZB2944099
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 10:04:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	U7+NZXfWPevYDjcUT8RGt4I898OgTrrPFlapVA3C0HI=; b=NZr9aTRX9qwbeSUf
	Cm4Pi/O1o/qRf3niKyVgFWbnfEH66oyaGRZXBk5l+BMFzXIMZ12IgOkZ3rw9W9m4
	/3olp2bAX/2LwOTQdbydVgcpJpVbggVTO765+NOsqJX/JGMFnkXMsxDVDVLi6atc
	ptTl5Pm/YCuTcYqIJToxKgeT8VbhZiUI3lvmiG7hxySamZmvEG3mAO7PZzOxxVpV
	/H1GWHABNOaMwuksT8UXrhRn7l0JTzGiInRDwV7gVE1JuZl1Ie0vvz1BYi95GUAq
	voYLC54e53aW+7Z1UMlpqwvnHMfLK8EvKfkBes/yHHcsRkpv+CPh0MvaslZPQbdk
	W9ZyKA==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm7hghj0j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 10:04:54 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f52b177bb7so8867895ad.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 02:04:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797501893; x=1798106693; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U7+NZXfWPevYDjcUT8RGt4I898OgTrrPFlapVA3C0HI=;
        b=h0m21jMCAB68rlaM38E3sZ7wUFTvLf+5opNb4cOMwrIaOC8v/k87kCo+Ftxjy+B3Bx
         RRah6GQLcViM7c2EEoX5NDYIS7c2Semgp9YmUkj8sL/p//RogPITSjF7BBgZVO0zWVvo
         OX5ty6SN7x2BOzJbU23XHxJoKjPS1A4/ul3DPRMY31VszryGafpelPFgEGauCHxa8kjT
         Ev15R00sFL47Bl0+wppS7P8NbIkXZUMZcoWxR6dXnYzI05sfIeYdDzxHeQP+kkTbWCr6
         30u3vEeDamyPep37Qb7uXSGbtIPH27Zwgyk8VlwblEoPHWpaDY3fMZJCRXbi4zP/HGtu
         6rIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797501893; x=1798106693;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U7+NZXfWPevYDjcUT8RGt4I898OgTrrPFlapVA3C0HI=;
        b=BM08jjDqihwMKUDFGfTWuotOFNp7BlFw+i2/8ooij72mJ8i+ZqOmr4Pk5vKTpGsRFp
         fdsTAugejAAvE4TW0UNSmwPuMnkX48K6v7Nx5knUYduDpOqtBL7fiXiu4YBZyYytL7YN
         v7SF0+2VsfgrayE0OHA7YO+DLkNK7N0vCfbzG7MHcBoHRnATr4Rxhhyrr8CVLdbKbr6D
         AmpGFscMh6uEeAvSpP2zF7Ggn8LM8Kx1f8JdGApaRAGn4CbuZ63o7nBc/mWUpWzpThpA
         Mkf9iinlEuRv7pe9C1p9dLwFAItUCpXdGIY0Hjj3fiwxJxL3THQ7LAI7tDrh0pOWbW6K
         QFSw==
X-Forwarded-Encrypted: i=1; AL+hErGXCFPRAhd/O1A6KNm7/BhHymt3VX/iJIwnc46YDF1x/sJU+sdw/jLOdk362LBVaQspY1psbeOllA1ZMBMr@vger.kernel.org
X-Gm-Message-State: AB4q+uGNBvuVyERYVRSGGy/tnCkDL7h0xPlFZTYy9y4aS5+tuDIzOsn/
	6sitNRcwrgRzCyqez+oN30IlpChjkrlQQays2bnZkE9qqsP+DTOkmi//YyCDqjMbEQDP29Us2T+
	bqFVcXt6cP7pXM+CXc0lo1f/J/Teyl+SxGevsTl+byjCiHQI22sMfYrulmzMqpNFjSR6N
X-Gm-Gg: AZFdTZcGu+InqlX5Wa5C9Ej9FAVVNTZN9cE70q6EyxSHzkRK5eIwvLzwBafvmCERFCG
	lW1FkBpu2tj6WkGcsnwsqppzzUb81QLh3iti1TjjjrgMhU9hIQm5Svl9+hYPbsJtqcyjOb0g8Si
	QjssJVysnfOmb8Ea7fzum5h66JJ/rjfWIXqYuDjSEfU19bWud9DJKv2SOGBUUV6hGGUWQPxuxxM
	Uz+tBwTXpt0WSExoSGUNFOJnQ4Uqzx9ho5rIlvLrPhTTutIs+N6Hoj3E2RZAlkHSKgYQnUkqs04
	pXE+4EKvAinyo8EhjmzDibxiGweGC7QIshO2KUo0n0nhzw4nBxTbNgKEn+sTopSxNCjwYNJhqaA
	eIVGn60Z7/tjNPgynsBh0BoGSd+4zbBoJZ3x1JUDXHM8Zvh5/+FT2BCgIujypzI7jpm/suLItqx
	oc7dOLfHpE5i2EUFk2nvYH6o9JuKUB6+8roMcZf6I7EVXtp6r7og==
X-Received: by 2002:a17:902:cccb:b0:2f1:906c:23af with SMTP id d9443c01a7336-2f548eb797dmr13422505ad.43.1797501893017;
        Thu, 17 Dec 2026 02:04:53 -0800 (PST)
X-Received: by 2002:a17:902:cccb:b0:2f1:906c:23af with SMTP id d9443c01a7336-2f548eb797dmr13422335ad.43.1797501892576;
        Thu, 17 Dec 2026 02:04:52 -0800 (PST)
Received: from jiegan-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e3e88sm71826335ad.9.2026.12.17.02.04.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:04:51 -0800 (PST)
From: Jie Gan <jie.gan@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 18:03:31 +0800
Subject: [PATCH v27 8/8] arm64: dts: qcom: lemans: add interrupts to CTCU
 device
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
Message-Id: <20261217-enable-byte-cntr-for-ctcu-v27-8-a74e60dc9011@oss.qualcomm.com>
References: <20261217-enable-byte-cntr-for-ctcu-v27-0-a74e60dc9011@oss.qualcomm.com>
In-Reply-To: <20261217-enable-byte-cntr-for-ctcu-v27-0-a74e60dc9011@oss.qualcomm.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>,
        James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>,
        Alexander Shishkin <alexander.shishkin@linux.intel.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Tingwei Zhang <tingwei.zhang@oss.qualcomm.com>,
        Jie Gan <jie.gan@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Mao Jinlong <jinlong.mao@oss.qualcomm.com>,
        Abel Vesa <abelvesa@kernel.org>,
        Yuanfang Zhang <yuanfang.zhang@oss.qualcomm.com>
Cc: coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.14.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797501832; l=769;
 i=jie.gan@oss.qualcomm.com; s=20250909; h=from:subject:message-id;
 bh=H7DVeAEbHtXjXTSFqCLHvC7U2tJyZH+fovXbYP6ztKU=;
 b=CMA70WN+5kRZHm3vyCEqQg2LJBfh4i0YNiSoy1/jQixfP3aZDRd2F0PlqGeeGwxkq7fC2OnPj
 JwPSeli/HPuBVVVCPeBF+5c+z2UabMfFGgbULuoTzl1S6YgG6MHsf7x
X-Developer-Key: i=jie.gan@oss.qualcomm.com; a=ed25519;
 pk=3LxxUZRPCNkvPDlWOvXfJNqNO4SfGdy3eghMb8puHuk=
X-Proofpoint-GUID: Qh-DwLoEpm_i-JdKM0VvGePrv68eHofj
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzOSBTYWx0ZWRfX4jqTgqPRmJlX
 R4a986kJ9mh5pZV4zK8rEo575mVTY+TkdVxKnDvnOr2C8xbZcCaG1H1guPEwYes/cijbEWRG3SX
 knSL0KzpXAUAkzw8k2uScb6lD9IEQ7oWOj05PIHfjHBTe0wRxEpFzyMLPHSL+1j5C5HMppFT9Me
 K47QrohfO96pEk25/2RbCC9JBLKzeyXqZg6pmYd7LYpRwaRA20+sml9INq4yGhfst2SfJL6B/GU
 RRzmCljkEL9861V6HN2aaWhE/bEO9lcA+lkFvgm1gUbTx6H0us6Ra8426rTCF1GQXvMUE8LZhb9
 hF16KfSM7dZlWZgybn0ERuvG97Pnk4tDXxeqsalHE/oOn3PZQ9ndzjdCsSZeyzkfSzesPNdbbGR
 bVXV8QQ+lApaB3bqai99EIpWcBtPV62t4usebNztB5Sl6g+ZqcR2tR8VRZ7ejH4mdmoTi+7kB3+
 8lq7KfqZsKqur95zcEQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzOSBTYWx0ZWRfXxg00HswOtD/E
 WZBuKs59AcSUo6WYVdBd5uZT8z8AEe4eLJJlhPynIEEvjoppLL743ZDQeUyWtBKJo8z0VkqGP9e
 bpHHo1dmTdmz1j4bjmHUZh4kTC90TJc=
X-Authority-Analysis: v=2.4 cv=LdmpeTfi c=1 sm=1 tr=0 ts=6b23b3c6 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=gBkj9RZkAcI1HbXH1KoA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-ORIG-GUID: Qh-DwLoEpm_i-JdKM0VvGePrv68eHofj
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 priorityscore=1501 clxscore=1015 phishscore=0
 spamscore=0 bulkscore=0 malwarescore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170039

Add interrupts to enable byte-cntr function for TMC ETR devices.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/lemans.dtsi | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/lemans.dtsi b/arch/arm64/boot/dts/qcom/lemans.dtsi
index 4e1755a7f2cd..0f2c4879b4f8 100644
--- a/arch/arm64/boot/dts/qcom/lemans.dtsi
+++ b/arch/arm64/boot/dts/qcom/lemans.dtsi
@@ -1771,6 +1771,9 @@ ctcu@4001000 {
 			clocks = <&aoss_qmp>;
 			clock-names = "apb";
 
+			interrupts = <GIC_SPI 270 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 262 IRQ_TYPE_EDGE_RISING>;
+
 			in-ports {
 				#address-cells = <1>;
 				#size-cells = <0>;

-- 
2.34.1

