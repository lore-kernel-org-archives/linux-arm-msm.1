Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796705339;
	b=dsaT3GMoKXTh84ZkKxSt8yEs9tem3ujQfEa4KN1Mvu4BpR1CH+MgrzYuAPdbohsCWBIt
	 Swy7+lcmkKBEdIDPUdEY73l40MtZZg6rFfEaW/zqCtsibvNnFL6Tp/Zz2mgeerBHkOi7G
	 8BQwOE+LNcSOAF7CGJ63m1K2SLwP8HJ+CqsZtfgtY6PulBrG3Z/gN2AIAxV7cJTkDbgeq
	 Qc7EJjNzkKROsGObNBpF9JPD1SJkCt6xzfX+qePpzyHh304PJ8H2MieQVwMcF5jHLzkFq
	 2elqEgKNEZY8Sla11ZZjAOcdhn27ouxDsjzyJrSviZWpFLydLaw6potwbShYPPcNkWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796705339;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=yaj3oYVQ+2eGdsX2/0RZ32607DW1gZqYUyBUq3uhsXE=;
	b=E3U4B57WpfY9SZpjuHKYD8GBU6f/PvGN1nOV2IlmSYgFTeJibqfgjVgz0fg7cMbBAFnF
	 21E7sUoSLqX9z0IOC0ZXsMsF6vUD2Tok1AIm3i649hm3dTe3Ey4QYddM4rUhAU09i9euX
	 AECehi25B1v6ebFDPXD8ZytRwAoHHBS9uj3no4c9z9ac70BLZF1cGpS88ce9b5lcOUiy0
	 pRSZDp1FUeRh+SV8407DiBkBp3s6Wrm5pt+ycuDvuDSCRST81ltjXF3dqSCoxz/rkTRSq
	 vhUa1yFDZtkR+Xzo/9Q79WhFTGF4FfALI1mUIaQmQFOLSs7QgPdXaFjucFmeNrqV7yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MfcWkAeD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=In7bcJPe;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38802606A330
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 04:48:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38802606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MfcWkAeD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=In7bcJPe
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7NDMAX864139
	for <linux-arm-msm@vger.kernel.org>; Tue, 8 Dec 2026 04:48:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=yaj3oYVQ+2eGdsX2/0RZ32
	607DW1gZqYUyBUq3uhsXE=; b=MfcWkAeDYjoxd5j6copPgXtb/2yuysLSYB3wtG
	HlsD+aiqQfmT5lGSCIXsy4MAlF3L8pu6jY/uTtWEsS042o62qh6RDcDy3fD0K/Dt
	KiLDGcDa2EV80qITGM9V8uRqHaj3SDy+GU9my6ZDzFz1uLSFXU8r9HjK3/sIQMrx
	oyu7j5+d8UMG6DS++vDHrnpMFKyYXYDRtK68TKsglTQW6lkcprMh16nsFLfipZGG
	nNdk3jF5FpEDf9mS2iAdBo74Px8DzOwcraW3p975WChfunSSRndssr1XlM4sRxCP
	cCUQLLUyEbqdG9sa5fWhy1SY3cB54n6n4BOtNbyluof0sOUg==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdw0ebp59-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 04:48:57 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-386a65fca25so6687056eec.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 20:48:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796705337; x=1797310137; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=yaj3oYVQ+2eGdsX2/0RZ32607DW1gZqYUyBUq3uhsXE=;
        b=In7bcJPelbkERKes8fiNFOZNbY6K2lkjTEnJWf5Xmn1x2COcZFmQZhRB98Qj3Mypp+
         vce19+c4TCHHgYpj6FJrf63iuRiGzw0jdYk7lcgAc6cvTA+uW9woVpYlxTlSzE50uqrp
         ivY7BjGValcXepq7IbdWIB2M2PwmxeNO5UnuakEBSIiom+OoISFFwRtF6f8jzHnwCqv4
         YEMSjFNJH5aYLZxO1Ge3DHX/K9RqIn5+K0i1blfJta9GYr7+1dOGSVf7cOqI8Qmu7KDl
         mKKknuW8DOMjfnhaoq5sHZ1nNezMn+7UMK5vxpozss6dNp9BdkWuMLrQVInETLavtOdw
         e7lA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796705337; x=1797310137;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=yaj3oYVQ+2eGdsX2/0RZ32607DW1gZqYUyBUq3uhsXE=;
        b=ZJFtBVdG2imE5cIoXeNPzM8x54U2JDVep6sjFwFy1Cv8NM86bToi0lxLWZiSWkbPuN
         DE50tSCTTfmAVUJTpoZkaSnx0fuPrcwqyohqRMpi2TIJH3rn5fmoZx/pIIfqHZI5q7Cj
         h1BtQp8ZygU4JffE0GX3a2efHVCJkOW+B6JNMk4zjcGuncIZ5U5SUqhRIB2XUAclokhI
         4zB/DFTSP65kgoPppZgu6ROqGsXqfKQmREIf68XjTFE8yFAZNVcgYX3H3XilguvaXYBu
         y/gCc/2MiORS6xor6F2qGSNo8mVSyXggsCDRRKiKLjsCvWLPhX12OS3V/ErYf05nMX4U
         xZ9A==
X-Gm-Message-State: AB4q+uEGMTfGASrVbPti84ITwjx8csVLm4WVQfVUfPJd0kNzTZLYc0yl
	0anz8XN//bxVE/s2jnPaLv6x6OXQn9ibs4vNTjJoEkY0gG1oxI6vHkNYpCxIUfPrCpeP/RXBygq
	YvDLSS//EmVrjwuYk4O3qoxaDV0lkEY8xKwqLbvyrja+1KQjw8desRck+5vUCnvECxpa2
X-Gm-Gg: AZFdTZfq7Unudt+pQugA3AyY1w66C9+bV+57ZsyNhW6jVJl032VIQYW4yErabQuhTsr
	hdTwn9DvBpp1FNlDcbCN1VMxywxpcZXiO/jZivaTeP+zw7NWBe8bwfIfTeBaHBODEOf6nIlYM6D
	O5epXgdPsebv74V/ZoBX7Ebmd04hiBPo6v7Lb3B8Kbcn5ggaWI/JX/b5L4iipHFyUeaz5rB7Q2E
	o6+7Q77Kd+4cwQ4+PFj32beKlCKInw1o68UrvjXWcGCQoZ/K5P2JyLb7TVcguBCdY3hp3zWbdBU
	PvOs+JQiycpknWQCD/XlStmuyfb6Zb+EZ8zMLYwt0yI83M3FCVuLEktLsQPG5YtX4vSuASEV5PG
	umToLnaXBc+jJu094xrgscD3dhGYxhLhcdm+yOmXBIrENoY0kMwEwwph2iO1wLBYpwFIhvbzqNm
	H9ZPOmVuj7C2ww+Yd+fxZBRECRTc5X0ji3MJy/roH6K1GQunTv1qbninM53KriqE/tLrAW6pGcN
	xIjK8xzyUrI
X-Received: by 2002:a05:7301:d80e:20b0:380:f112:3cc9 with SMTP id 5a478bee46e88-387521b9163mr12397000eec.38.1796705336513;
        Mon, 07 Dec 2026 20:48:56 -0800 (PST)
X-Received: by 2002:a05:7301:d80e:20b0:380:f112:3cc9 with SMTP id 5a478bee46e88-387521b9163mr12396959eec.38.1796705335983;
        Mon, 07 Dec 2026 20:48:55 -0800 (PST)
Received: from hu-kathirav-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd23sm49525446eec.8.2026.12.07.20.48.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 20:48:55 -0800 (PST)
From: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
Subject: [PATCH v2 0/2] Add a few minor enhancements to the Qualcomm IPQ
 GCC drivers.
Date: Tue, 08 Dec 2026 10:18:41 +0530
Message-Id: <20261208-ipq_clk_changes-v2-0-0af7caf96086@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIACmMF2sC/2WNQQqDMBBFryJZN5KMVkxX3qOI2BjrtGo0o9Ii3
 r1Rl90MPP7/b1ZGxqEhdgtW5syChLb3AJeA6absn4Zj5ZmBgESkcOU4jIVu38WZEq8l1CIBqaS
 KmF8NztT4OYz3/GSaHy+jp12zNxqkybrv8XKRe++0K5B/9kVywSuIwURVrJI4zSxROM5lq23Xh
 f6wfNu2Hzv9scnHAAAA
X-Change-ID: 20260825-ipq_clk_changes-f12f06219193
To: Bjorn Andersson <andersson@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Georgi Djakov <djakov@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Varadarajan Narayanan <quic_varada@quicinc.com>,
        Dmitry Baryshkov <lumag@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Gokul Sriram Palanisamy <quic_gokulsri@quicinc.com>,
        Sricharan Ramabadhran <quic_srichara@quicinc.com>,
        Kathiravan T <quic_kathirav@quicinc.com>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
        linux-pm@vger.kernel.org,
        Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Proofpoint-ORIG-GUID: 1jcI0dcsYH-KaQNfg9mB_lXOcp5SC7F9
X-Authority-Analysis: v=2.4 cv=GOSdgeNK c=1 sm=1 tr=0 ts=6b178c39 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=20KFwNOVAAAA:8
 a=IpJZQVW2AAAA:8 a=XOp6rQRlVM7cOMTc19QA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22 a=FO4_E8m0qiDe52t0p3_H:22 a=IawgGOuG5U0WyFbmm1f5:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAxOCBTYWx0ZWRfXzRZtObGq8daH
 ckNzye79MRZeUMzozpp2q7aRrj8dzijCuWqjpz4pt+l+O969+m2kqKnBMfYOYAVigNF3u2WPDNM
 mXDQiY6iCTDNHiCpfzpi/TSrQw8gagEyMIZKLZmb8bQQKsQ7BUpF4l48WFk2oRmyfYQqEy5SxZU
 B6QoujldVIS99ytZ9KnshWoIQtcHnW/99KYNNUhvhSkFXJZzU+W8OXtJpAKPlb6y1Igzklbua6r
 lOjtcWg0+gRChUziuy1SzlMPj0N2v2xAHdNDt/oaye9mZS1yErv5/RjXS0unIIQhdMnO3HgloU+
 kPcfslisedFZueEiCVfZ23EDQraM7wdmsTjWl6RQvnilT7s8IyPxXo9EL8Fqkl3ZnhUBDVx9EcJ
 lqdRfJ0n2eo7uIIzCFooOPSAoknrF5kUMY/gCxZCLQYscN+V8PvjEtRNIdFVINOZdpGKMPinbVs
 B870+mH4mh0WyRFU0vA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAxOCBTYWx0ZWRfXzoQYAZePIJaY
 IrOqWq5Wgt15Ud3Y1QMUeDImYscvDM5RXT2xrUk6CEuNokPc3F5T0uFhWItalUBBMEgFUqsFqWf
 PgKS+KaFFOA+1NvqBWblC0IPRoYLiIE=
X-Proofpoint-GUID: 1jcI0dcsYH-KaQNfg9mB_lXOcp5SC7F9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 spamscore=0 clxscore=1015
 lowpriorityscore=0 bulkscore=0 suspectscore=0 adultscore=0 phishscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080018

This series adds USB, NSS, and clock-related updates for several
Qualcomm IPQ SoCs, including:

  - Configure the USB UTMI reference clock to 24 MHz on IPQ5018,
    IPQ5210, and IPQ5332 to fix USB enumeration issues.
  - Wire the USB3 PHY PIPE clocks to GCC on IPQ5424 and IPQ9574.
  - Add NSS MEMNOC clocks and corresponding clock and ICC IDs for
    IPQ5424.
  - Connect the IPQ5424 PPE clock to GCC and document the required
    clock input ordering.
  - Add UNIPHY XPCS reset definitions required for NSS support on
    IPQ5210.
  - Fix IPA-related typos in the IPQ5424 APSS clock driver.

Signed-off-by: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
---
Changes in v2:
- Dropped the IPQ5424 related changes, will send those patches once the
  conclusion is achieved on the binding update. Remaining patches are
  independent of IPQ5424.
- Rebased on next-20261207
- Link to v1: https://patch.msgid.link/20260921-ipq_clk_changes-v1-0-d242e3d49648@oss.qualcomm.com

To: Bjorn Andersson <andersson@kernel.org>
To: Abel Vesa <abelvesa@kernel.org>
To: Stephen Boyd <sboyd@kernel.org>
To: Brian Masney <bmasney+clk@redhat.com>
To: Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-arm-msm@vger.kernel.org
Cc: linux-clk@vger.kernel.org

---
Kathiravan Thirumoorthy (2):
      clk: qcom: gcc-ipq5210: add UNIPHY XPCS reset entries
      clk: qcom: apss-ipq5424: fix 'ipa' typos

 drivers/clk/qcom/apss-ipq5424.c | 10 +++++-----
 drivers/clk/qcom/gcc-ipq5210.c  |  3 +++
 2 files changed, 8 insertions(+), 5 deletions(-)
---
base-commit: 065bc586f60ad077f3887e9d1ebf3b8b9600aecf
change-id: 20260825-ipq_clk_changes-f12f06219193

Best regards,
--  
Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>

