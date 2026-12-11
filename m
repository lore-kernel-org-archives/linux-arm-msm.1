Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796962354;
	b=WHfB3pbBzkio3Sa4uwK3UtHH25NQ0+SjSBW5LZYxi8S+tYQ7UBwR2Kig+6U/x2vnQHgx
	 0dYN/cLGnN7OymNwg3ZwTU5BPHnfbQKTa6E8IPutLB/x2TS4gI5gMbmcJoQhs4BlBQZ5W
	 mK3TPuYkrUmtlQRTgQPhIAf5HE+Cp//6biSLrGZMmp/XJoxFsBbyXP1mpwKlvi4LCsCN5
	 QdlbcsQW2U3kp0yY6/S3i7yPymODTWQlxtz4mDYJu6uBZfR6FOXbhuf7CiuwDBplC6KR6
	 7M93dvshwsyKmPRMT4Tf4K1wgtwKD+QJO2hpxUUBIH5KuYqvPe9iWS0Qx5aWwPkPHuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796962354;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=tkfEhJATf828qNkADDRtTB5VXw+YOlmIItlspKMdNO8=;
	b=JAq2bIQrTNHORe+dvKJdJSacHLMJEULJuYxFVXfCK34rnwwLLWS7pjsweOn0x/5vaB9m
	 FUqhi8frFMlz+hVh9tIdBBfH/JnnHxVfkjGm5Fn6NmfTluwzS3KPO+464/og3+vspVclb
	 hbo85kJ4KLHjku1qJ4lav29KXpbGTbQV6gEgYJzqoilMvwsmJOXjXRAQwPsWDLtBUgo02
	 Urqu157TxNm7C0h7YyO+MQ4ZqqOulQzxNkKCXAYbPqdNnlb9OPQpz5XlSDlrax6BuRxi7
	 MqlT/MH4W0JwUr+uiKEfnFleALP5zS/cE/WINGVFfvvRRbCZypC7dIxkNeeQpJR9dxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eWwUMejO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=d9FuvJwp;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03871606A31D
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 04:12:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03871606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eWwUMejO;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=d9FuvJwp
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB2wa2m2318984
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 04:12:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=tkfEhJATf828qNkADDRtTB
	5VXw+YOlmIItlspKMdNO8=; b=eWwUMejOvGW4B4VD8syYW+rM4Wdw7CtTrlDftX
	WSb03ncFXGSxnMT7k5l59K3gsHYG1pDnPXlfoHN/Ayl8ZX3/DzdPHZ3ZJzC+ahin
	LUSy3CCLYnuUAhN2kZCKhB+DKACP71NTa4lEhUReOM5FRAcxr8I2ytT5MozW/bIv
	qwvfY2aGqpxSUn+1UCg2DLYuDtyvFja3IT3EpdqWZhzP1BYAzmdpdLWdbBFd8sHX
	g1d/CiZlacv1sbTCMmYUFR51Wt5D1ktyIB3p6nqIQaqEuMTRdhhIbHVIxUJQ8ues
	/9dQLYbXAxKKWTMaIgLuWCF3FcF06FYEuE6FAdp8snAIF5Zw==
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3hth9f0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 04:12:32 +0000 (GMT)
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b5d5f27b91so511527c88.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 20:12:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796962352; x=1797567152; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tkfEhJATf828qNkADDRtTB5VXw+YOlmIItlspKMdNO8=;
        b=d9FuvJwpCvt4j/DYbLerSNrjYDA8iQTScAYr2w/CImbMai1HiLAX3YByrZzj7c4081
         Y/Q/PzpbpQRx4H+n1zg1oVkUQALjSTe0LcuTbEA9dTwAziOGQfxYIimU4ALOScmBxomH
         DKuaJ54kIbwLkTR7AWdMP+GThEfNdvZquO0X3bYFg9K1IoOTbpamFAWdPvbHRCCduQqd
         mdDAqnLFkipjNDnSUQlA4irZlh7Ojgnnm02G03seBT7aRGQR3V2QOze/A12ynt1bk4fL
         GzTMg5QVnF9jzbbNfmuvN59pSI+zLLt+s9j2BChyHk2hOniTvDutj6oGKRUYbfDVEo6p
         c8Uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796962352; x=1797567152;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tkfEhJATf828qNkADDRtTB5VXw+YOlmIItlspKMdNO8=;
        b=YV69eZ9WGEbrRZIW6l0TtteOO6EekHmnkUMZ6KndAWR0S/4EtZw19+7PTqiqIFCcW3
         zYoiWuMj5hX6Ccz9kh5q1wJhbbUGk+rzVBn4AIt2ZatcnlEET073nZ/wsNmN4hktlZgJ
         8NG/HjeyCBFKI2jTyBwn8QX3/v4rmkC0z7iIaXCh7v1tldJJ1200a2xU8nK9WNrGIHap
         uH+A9zqAw79i6DWDiF1xXq42YSUeGx4zucOvZbFOe4xSiMq8eJWzU6ZwyA9w6GX3HLiW
         2RuSOS3LsfCZ7Dsafl0l+dl51I7p+K6IRopoiYT3uL7PagYL0BEnOJqfMblBWV+zaWMJ
         9feg==
X-Forwarded-Encrypted: i=1; AL+hErEGenr/+vWfNwUbf6Kn/dRMIn5F3zvp+IrcsUIGjoRfJDqhu+2uOUNSHskmJaIJM45k8QauQEsaIM8QMb0N@vger.kernel.org
X-Gm-Message-State: APuU4Z9TUIdL9KRdanJfAIozz45TL5wuJMyEVzd94tmUTaPKoStiI8KH
	aohmjbofWXQz3fiIbp5LEuD7FdmK7p354UmJpm+DvSQ/MbMBplNEr499dIhU/TcDzFnxFNGhdGF
	/O9ox3T3cyaXxEgO7uSIMoEYyH3iq1Trcf33bfpj/ElbSxx8W1AWWqVk9h292ytPl8tV7
X-Gm-Gg: AZFdTZcW61oRA4JjvjpbwfS5nyXZ53DUrxsXwEAy8Vx9VmmE/xqy+ueSGs/Lh0e31WI
	7ufRtecrLMtQU4wrhlQIUyeStTI44ZjxfVV+WSfy0iY3kosA4Avbk9ggbeegY387wELjV/9aPAs
	fXxfmjcpa7avbsygo3ifIF9mI4aBaVibU1M4WK+aBm8wi8F3brpHkug7j7tP+ZckkV91BYi7G/w
	+2vKmmlRc/N58UJks/4GF4LlLaEMPPrWsGvzc7vduR3eXVnKdTSIiLcAHvgRnQE7fG2Vtrdu6d0
	weRpHnSXfVmkMeF9rxkI+1BNiXZJD0gcozBZA+tkc2Iwy82KrH1uvQkpRhM2LA3Hpul3T6G/gqt
	7ZLBRJubF1XDYNjWvaG1O+xLWZQvaiegdHViolwav6cLZ9bnHhRfbQIsVLUo23MdefzZ9g5NX/b
	hv7xU2dieCpiKPrdKfn5YInw9JE4TL9BcN2/9aE1PXQME=
X-Received: by 2002:a05:701b:424f:20b0:1b5:4b48:b9ee with SMTP id a92af1059eb24-1b614de3d9bmr1419364c88.26.1796962351677;
        Thu, 10 Dec 2026 20:12:31 -0800 (PST)
X-Received: by 2002:a05:701b:424f:20b0:1b5:4b48:b9ee with SMTP id a92af1059eb24-1b614de3d9bmr1419347c88.26.1796962351065;
        Thu, 10 Dec 2026 20:12:31 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618c54848sm1273485c88.15.2026.12.10.20.12.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 20:12:30 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Jie Gan <jie.gan@oss.qualcomm.com>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH v7 0/2] arm64: dts: qcom: nord: add CoreSight debug nodes
Date: Fri, 11 Dec 2026 12:12:00 +0800
Message-ID: <20261211041204.948381-1-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAxNiBTYWx0ZWRfX6cuLSrnHtZLZ
 y0Z6JR/ll9HatQXqbYpw1hs5basHX/8WluOV0VpBqAAfPFAydt6ERVp1GHDwpEN8aZYJEsEfpn6
 WejjnmzR+ebWigocH9h/Y/PVAN8N+Ynaaj0ItuWNWsFJjpfxMQXw5RcVTRcinGzEDHB/gL6RwZ/
 jIggLMgWPD4YtKlzArazH4SlxgI7F/my9rFASQegAeOrJes1OOVXXVrLjShx6cm2MEcQIAMF2co
 to9An4tbUVWnPV4OVkl8+T9c+Pi9FHRw3LpWTPnWK0OwjpkWTPmxhOvj9dlU6h42nRifYIe60OH
 aJgiBcvu51ewP1zVJG19rkC8JkMf06OJh4uIUjKt2zTa4WdqGKrOaiRxDxwBGs2zT+NXh4tEywp
 6dDehmCiH6qP1v494/quJ/+S/ajYSy/UPux5QOijpnkrS5uRbXoUg26ZN3dwgIqUbJA8mVoDlXh
 PjKGvoxsl3Rfvmorveg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAxNiBTYWx0ZWRfX8iohY0TLNunk
 ROn2JQwFKnJle/fezxjw/aZIPmmOIj4fNYPs8LXK7afs0Zby8mZLt5IRdmBVv3HfvrydbDWJd7e
 e3BZowkQUtQ8Xm2N2iXW4LkEI1hb8gE=
X-Proofpoint-ORIG-GUID: xds6pRAxPMwG8l_dIGSICni4X7z5WsaP
X-Proofpoint-GUID: xds6pRAxPMwG8l_dIGSICni4X7z5WsaP
X-Authority-Analysis: v=2.4 cv=F+HC5ahN c=1 sm=1 tr=0 ts=6b1b7830 cx=c_pps
 a=JYo30EpNSr/tUYqK9jHPoA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=VrqeJxwALhqxttaQB0MA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=Fk4IpSoW4aLDllm1B1p-:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 spamscore=0 impostorscore=0
 phishscore=0 adultscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110016

This series adds the CoreSight trace topology for the Qualcomm Nord SoC.

Changes for v7:
- Add label tn_ag for TNOC node
- Link to v6: https://lore.kernel.org/all/20261210035442.762233-1-shengchao.guo@oss.qualcomm.com/

Changes for v6:
- Drop stray blank lines at the end of the DDR0-3 TN in-ports nodes.
- Add nsp2_tpda, nsp2_funnel, nsp3_tpda and nsp3_funnel labels, so that
  board DTS files can disable the NSP2/3 trace path on boards where
  NSP2/3 are not available.
- Link to v5: https://lore.kernel.org/all/20261209084023.534529-1-shengchao.guo@oss.qualcomm.com/

Changes for v5:
- Rebase on next-20261207
- Drop RFC tag as dependencies are cleared
- Link to v4: https://lore.kernel.org/all/20261130141919.105669-1-shengchao.guo@oss.qualcomm.com/

Changes for v4:
- Rebase on next-20261127
- Add arm,primecell-periphid property for tnoc and use arm,primecell
  as fallback (new dependency adaptation)
- Drop cti_aoss device due to it has issue to powerup on secure device
- Link to v3: https://lore.kernel.org/all/20261111041956.3639092-1-shengchao.guo@oss.qualcomm.com/

Changes for v3:
- Rebase on next-20261110
- Drop RFC tag as dependencies are cleared
- Link to v2: https://lore.kernel.org/all/20261028075044.431228-1-shengchao.guo@oss.qualcomm.com/

Changes for v2:
- Tag the series with RFC due to dependencies
- Fixed the ddr2 TPDM labels: tpdm_ddr3_llcc_2/3 → tpdm_ddr2_llcc_2/3
- Renamed tpdm-nsp0-cdsp-llm-2 → tpdm-nsp0-cdsp-llm2 so it matches the nsp1–3 nodes
- Link to v1: https://lore.kernel.org/all/20260922100850.527109-1-shengchao.guo@oss.qualcomm.com/

Jie Gan (2):
  dt-bindings: arm: qcom,coresight-ctcu: add Nord
  arm64: dts: qcom: nord: add CoreSight debug nodes

 .../bindings/arm/qcom,coresight-ctcu.yaml     |    1 +
 arch/arm64/boot/dts/qcom/nord.dtsi            | 3077 +++++++++++++++++
 2 files changed, 3078 insertions(+)

-- 
2.43.0

