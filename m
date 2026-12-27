Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798343642;
	b=GjI/G0EbYsvlwcQCOIO7CPUhq1lnmYhTjFurw8+gloCgKxDypFVvl0Gpu3fGYdY3TtZh
	 lB2PIPWWLAebMd2cMgpFHVdcg/ADTpteefK7ZLAACqnVNco6X8A8DonWquIRCYwxcpDdM
	 GeaZ+w2MaL67ZRWr+Kckcxg5wng1HbtAO9ekzZT48U2xK4dRf7Xhxrg2IPJQ8YsPiNour
	 e6x/D+A9LBQVXc6lfjlcF2Gj23QNZh1iXyS77vEYfdzLuC8xeXO6dwet+8w2axa63auO2
	 MwcjXhTczKJvNFGNgQ0GvX8FW9aHLA9IrYjzyKdm/5p+jZu/dDQkobZ3zTUkHDZu6dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798343642;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=MNhElFuTL/x614Xe4zIeSJ0wrDGN17An5hoLj4jMYck=;
	b=jWC3jWR9vCC+6EhafEXEbaAKekuGbgCwd4tudUYaL7EbV9t7FxXSltYbGiWe81RZpiQQ
	 wh8aJy+LxZ14owjzJmD98CBOoVPQzZgw+L1yFNPIhRqdPPpo5qjvfxpgdDD9xL8ML/eQl
	 xaSD9+4UOSAG+b5JPN+u7chyjKhP/A4NbUMgzMdeMOoDKk36xfRdybnn0c6FR2L0YhNG/
	 t9X6mnxDg2n913aKu693PrIT35xisomdKrzK49kMbSDHr0IGGe5PH5PRRmaHVrcf5fgDg
	 lyFAgeVcFN9ZW09fRBtUEdoyA4qgA1lmzJQ+l5FX0HQfpI+cc4G3+d8CGzZJGsXuKUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=W6774c8I;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VL5CkC1v;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2795606A31F
	for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 03:54:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2795606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=W6774c8I;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VL5CkC1v
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BR0kjKK922466
	for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 03:54:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=MNhElFuTL/x614Xe4zIeSJ
	0wrDGN17An5hoLj4jMYck=; b=W6774c8IRMDZmer5hsbisv2F6PqIZnQDPtaT00
	teMNGIy8yvLTvUPWy2aPEYyJS+ayJNhqYaDW5tAWRYXeOnHbuJ5ckdOxsLH0aBkk
	OpbzE340vx6d6S9WIBTX6D4fovQtJbpFBWOAivyDXyDQCHmkacS2UI0G8gv7pxr8
	oL6Ah84iFA4uQn7eYN2xDzgfK96e338pYblTFjKXDiHKoJaYBI+cpO2sgQV7WYVw
	fJcXWW6l5iZLL5R3Wwr2uWCPZ6kdyWjyTEh4TYrFFgCCZAHu083GSzlhl28KYWvP
	y+tI6DjlFX7/VhjIqM/jT5udKC9AoyOxW1MmfdWjmEvavMtg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt2xp220k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 03:54:00 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94c91069873so832540385a.2
        for <linux-arm-msm@vger.kernel.org>; Sat, 26 Dec 2026 19:54:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798343640; x=1798948440; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=MNhElFuTL/x614Xe4zIeSJ0wrDGN17An5hoLj4jMYck=;
        b=VL5CkC1vuZ48ZE7mcHu5dJvC1t/kZGMxMLPfxcPmNYgM1zUxHbj7a8Gsy30y1i5k3v
         d1AJQZG6OsPMqJ57wTgAw1y5j8FGk/Vhp3PihwNAudEXO1aQf92iz/qQRa8D71G7bVe5
         Q2G06Ay50IPe4hkOXqhtF6jgVEGwLUw9U/hYBRSeDKjP07eueEtGDj/qojangcwm64dE
         e49YFOv9NBPv9uUQv2R2zNrSfMuJb6YJLGDPDS30YuY1tJqmGX7twZS6tRhUnN/8MfVb
         Ea8B159tqI+Mfw4PnA5GHsF9cQIgG5iWCPQJl4M+KiKxMLevHB1Hrs8+AC5VD0GTx1sQ
         bdAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798343640; x=1798948440;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=MNhElFuTL/x614Xe4zIeSJ0wrDGN17An5hoLj4jMYck=;
        b=b4s4WCgSVEncnttOaAwa7c05qXQgHx/ogNNkTFYci7K1EhpZKk888qUvP6nuz/JUUu
         qVFQb0vHg+O6fGtlJsB9RoEmteWy6mpe7oPxjOmp4bFWl+j5w75dwquzDEG34wQ9mqg0
         3DxouMdONLaKJk/3IfsKx5FAkd+rmtHUGeyQoc01he7a9pNMdjQnk99Sl11e+JOfBGjv
         66rTOWqhOfbk+9qHnxgwhh7/eZyfiXwbWqej3G4VTrC4Ybau2R02/S/puo9oZ0IjXIPy
         GbO8v3w7405XhEqnmsZuLvN2ot0MacLiggTATx8w9o+tWPtxqiYgxAoSZe05Hf1b8NWv
         TZMA==
X-Gm-Message-State: AB4q+uFo7yYW+1xjvDSF7KkkPvtaqle5Srxj7WR6+uu5c2zWUWTp+XJ1
	cUZEx6NjgCvzaNjdNtki5yrbhtNoAgJqm6w+vD9IM391vnLUPq0PR8STwGHetwQFqOD8WgoOvfL
	7TqKAx/hRt9ou4x3nVCVRGAkZLFsCookvGOBNVCm27KC33qqBoBmZHza9Vx6WvqPUphs3ZxWnAT
	g9pH0=
X-Gm-Gg: AZFdTZen/MrQAvIwqXwwA1VcO5qAV885DR8Qd9lIkqM3hRPeuDOtqdltNrko91PeLsl
	22tA6UBA5FraRR0fKnHrZR7u6JFrDAIECyffw6kvwPJYur5SaGR/cCe7ViOH1jHos6sG0feMWxE
	u4Wh7EqyYRyaksr9tlwylZN5ZINRDwZ/s6sgZATeT9sODrl0+5De0roM2fELyEQ1u2kkU/gGKom
	doC4tMkw4XSdjP5ktjiDt8PAuDkYjzQ5RAziZJVqAORoT47s1TswPnyhJCWnzgKugsK2MShwd7g
	jKrsZhXzXluDhEUmmlJha787MuOc9H9nTALq3J6Y+0795/AaUBnPcQhVshw/bgYGK4mbMjFQKfe
	x5UkX7WvTvpZFqr6vbPukezewvuI/o5PmAC2PNWMC+yf7FSORoz00N/6PrrU1gQTJBmEdD0GUlC
	/i5TYXh/i86m2kryacQ9uOhrpA7dVcqg6GtSpW5JSGQ4UgZDSPOnvKhrN1W1jFXjxhYeJnEwpq
X-Received: by 2002:a05:620a:4552:b0:94d:c1ac:f31 with SMTP id af79cd13be357-9562c2ecbf7mr3332579285a.19.1798343639810;
        Sat, 26 Dec 2026 19:53:59 -0800 (PST)
X-Received: by 2002:a05:620a:4552:b0:94d:c1ac:f31 with SMTP id af79cd13be357-9562c2ecbf7mr3332576585a.19.1798343639355;
        Sat, 26 Dec 2026 19:53:59 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c59565b495sm3427744e87.42.2026.12.26.19.53.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 19:53:57 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sun, 27 Dec 2026 05:53:53 +0200
Subject: [PATCH] interconnect: qcom: sc8280xp: Keep the PCI0 BCM alive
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
Message-Id: <20261227-x13s-reset-v1-1-a27450b61f62@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIANCLMGsC/yXMSw5AMBRG4a3IHWuibTxiK2KA/rgGSC8iEXtXD
 L/BORcJPEOojC7yOFh4mQN0HFE3NvMAxS6YTGIybUyuTm1FeQg2ZV2rbVYkeQpHIVg9ej6/WVX
 /lr2d0G3vge77AQXE+TNuAAAA
X-Change-ID: 20261227-x13s-reset-3db1368075ed
To: Georgi Djakov <djakov@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1547;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=1ezGAj2wURf6hjc06vHEHOlUOoqpgZj4R1cjv7r68MM=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrMIvSSxWRLFRRGy8Vn2Nw+eDybtqS9IfCFAFkk
 kRS30077PGJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazCL0gAKCRCLPIo+Aiko
 1WbiB/9b1ihHbrd7gO+78bXHOzDO6esdrRw6pASKyZXEzCANXF0j6CY5HZaTp2StCEG9WzeZZnX
 EkoejYqfLR5SpTQSFyWGHnd9Ly4IZoApDLTTH57jn4MyjGfmpHT5bLglBgXpK/bbq9QtLGJ/rDg
 d14hYozfEAWe727vFnDpUaRWMUE0muTc9ScJCyoFqFsCTTJMkiIM+74mJJqf0Kl26r5ZQaYgYY+
 DrJFbsnwyfLJngbdaLAPwZaBQZuHoA6D0KVsllobDVr4ZxkaRbCRdSds6ZaAnNdFHjYYPdae6cb
 DWgu4VdNj8N8sUO2EY9hG5j61g+Ts43DSJwn7772sGw+FDgY
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: b-oZh_LMz-t73ebkj6nPkD_MHWNZyWrp
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDAxNSBTYWx0ZWRfXyK5/Jz5w63w2
 KBJpvkjbawgDvNnU5T4r4dETGZjM7Qb8itMvJXwfij132Eim7JK6rk/PPSBDBLjATneUH0LSflC
 hxlPoFplJKKe9aGJIks6sxG/V4a10UwG/4x7zb+6xTlpF0oYTL8NQS19wSMJ7YS4jEu95vfJJvc
 UqLQqnkyMD6wpn95TRQRRHEb+iRrUKhBpXWLTABzpv7NmCevtqeVErEMovx4wXlmbs+RW+9cSQ6
 OHf1Yz564WTXNV4Sjw+/wxpuCJijN8NCHpGvNr2pBaTnW8bIhxIwG1mE0eRiEN1/pYsafqJnukw
 adOpwAzgvAzi7TbJgBwmFyN1/4KkPeNsrhtGOA2b9gM7aJlNbEB00hHeSeJKoQAuE7iRcLlUzV9
 8ip0Tr0DohMHlBvbvUoK0PFUVXoQciFa3tH0rl7qVIN9T/K4lJLowTm+/6yUuq4BUbLBPIEP/Py
 qEdJcYvOVflxCJqRbwQ==
X-Proofpoint-GUID: b-oZh_LMz-t73ebkj6nPkD_MHWNZyWrp
X-Authority-Analysis: v=2.4 cv=CrEq4X4D c=1 sm=1 tr=0 ts=6b308bd8 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=joBz3NhMdxHwNu9Kj6kA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDAxNSBTYWx0ZWRfX2ywc/s61bvDu
 vgyl+ol/pi2/acOvHrAy4L5L5pG5dA+zmtrOWcyBUSZy3EKI4bQKtU7DbV3sWe6fksU+Hdh2EXP
 v8zHFNko/NNFWjAkDNb6ZIOxlwYrX74=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_01,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 adultscore=0 clxscore=1015 malwarescore=0
 spamscore=0 bulkscore=0 lowpriorityscore=0 priorityscore=1501 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612270015

The Lenovo ThinkPad X13s resets when resuming from s2idle once the
interconnect sync_state callbacks have run. Since commit 2cc0e7454c78
("PCI: qcom: Add D3cold support") the PCIe controllers drop their votes
when the links enter D3cold. That leaves the PCI0 BCM without any vote,
and the platform does not survive waking up with it off.

The problem stays hidden for as long as any interconnect consumer
remains unbound, because the interconnect core then keeps its boot-time
votes on all nodes. On the X13s it shows up as soon as a driver binds to
the video codec.

Mark the BCM as keepalive, which provides necessary votes and still
allows PCI0 to be turned off while the SoC sleeps.

Fixes: f29dabda7917 ("interconnect: qcom: Add SC8280XP interconnect provider")
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/interconnect/qcom/sc8280xp.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/interconnect/qcom/sc8280xp.c b/drivers/interconnect/qcom/sc8280xp.c
index 15e284fcd89a..8f143bb2e813 100644
--- a/drivers/interconnect/qcom/sc8280xp.c
+++ b/drivers/interconnect/qcom/sc8280xp.c
@@ -2141,6 +2141,7 @@ static struct qcom_icc_bcm bcm_nsb1 = {
 
 static struct qcom_icc_bcm bcm_pci0 = {
 	.name = "PCI0",
+	.keepalive = true,
 	.num_nodes = 1,
 	.nodes = { &qns_pcie_gem_noc },
 };

---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261227-x13s-reset-3db1368075ed

Best regards,
--  
With best wishes
Dmitry

