Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797380801;
	b=fnuXT9Sz0CRCecQJtiVatLEcUJzre63dyLS8mlsQsQQb7aEgh3YkkaiXJ0fsen485xR8
	 aDkM1ojtFnEflF4k3jq/PIS9NihO7Ft0TzsWYBQzlNrjvtBytyD80mTnrx5eKZm7x/xk6
	 1TiMwLu2R9uXG7Xo9OduyvtJvWEcV1QkOkFsn9kTIGgS1vNBcR2CZd+L2hTPne2Uz7Yl3
	 9Eo2POXDA9u2z7H5CrFiGLLYJQiwuQX3xOs5R0HYhp39G5nlfnyRrd8VSdulTBLwuGlkW
	 7FOiTZKewIGB/jPylU6BKsUFW/M1uzHxQszBfFCGxE+muNIzHmvzbzdl6ZjT3QKULEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797380801;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=o9u+P6gEOgJMQ/GpjtpfMXAP39rfA350kQ+iNcn85o8=;
	b=nPm1ouB6cVYj+bVk9pwALGeUThyy8UOug4NHcCI+SNFTMKujWMyULBcLtNedgXUxhLCo
	 kAquoxzNxps4NTg2e0M1akDr0PODV4dARY52hHiKI92w2NiXLCKi9HL30qi68MbPjyeoR
	 JMwrHtjBrCbJaIfxAsYUcfgiDI4aEbU8o7/MEyyWPHJzL7iN7XsvBePx8uKRCUrsBrXFo
	 AxZN/+q7TYrNB85unVRSukc1kJrIzKyDanRs5A1qxKHnztdhX7Es1QsqLgHx7RT286J2I
	 brnlUlLCKp64GDQya2ZMazktnBLyyt5JmjeEWLVQYScmEFnUtqaXYAT+ZV+LVKhxoiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=im4q+eCk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JVWa9gTA;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6704D606A31D
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 00:26:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6704D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=im4q+eCk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JVWa9gTA
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFLH901109452
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 00:26:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	o9u+P6gEOgJMQ/GpjtpfMXAP39rfA350kQ+iNcn85o8=; b=im4q+eCkq2jmNZVy
	2KeAefL0KlMsrw+YJ+TITrStjElTbSYaZf4sBAkzvy36C+qiKbpbhfTqDFzf6trU
	xqiWvq8deKQMagnsI4s5ucowRfcJi0UEmS1BsKalBgJIA0w2Y/0fxJmRVM8Rbkf/
	3hLqnbbjQ1bcZ4Qpxqr9s1h77YPgu1NTo8d4uhSd+ZevOlj9vhdL/+pBJcAY1oiS
	zci0HGOKwrhwSla+K+qfPaLjIsOGxvJfbsaKE+jivQI98ogImZclrVSvK8fVnB42
	bnP+NlDl9X6odAiWR/I25jl0LYHkWfcrN5As868a+byMpF7+q4T7InrXwTV6TQMj
	Er0rBA==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk17e3y0c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 00:26:40 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55fc89a25dcso32662201cf.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 16:26:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797380800; x=1797985600; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o9u+P6gEOgJMQ/GpjtpfMXAP39rfA350kQ+iNcn85o8=;
        b=JVWa9gTA1bi7IYByFdTDpfbGGgRxknu83+/9GJ0vT7ic8WafRalmo9YFlgsivU6Rro
         dw3MPI7AEHPsB0HLYNCi16XA/YmUE+tJhz8PDxHoi/gmkg132ZFRwpaOUO0Uv2Ryjy/e
         NARvg7H3uJHs5+3r6qqcM8OYJnzxbi6PoZ6QHmoz9GHlbfOiCT3fjurL95LJUGmHxHeP
         Xjt0UmJlbsNh3QYUNX/C2EJ0jYm8e9BQWX0P/k+Hopy57n5S3R6zVbsmZDhRCVMBeC/g
         8XwaSPBL0VL/xbd6/E4ZjsjJ1xu7h3KTDkPdMtZ3k71JvIUkUY5b9Qf2wQoFWuAhxyAm
         95kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797380800; x=1797985600;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o9u+P6gEOgJMQ/GpjtpfMXAP39rfA350kQ+iNcn85o8=;
        b=gSltSkzG8x9XE8m5Z+tz08lLUCVgpqzXkT5p4T2WOC1bl6OZWM2Li67NVjqkwjYBm8
         O/G9aEd/nho0S+qNn54iLAuXxML2aHTnLVJc6OjwyxYK7IgVSkdaWaNTzYv4XB/Wma0I
         JxsEjPiqy8UuDPZqSbWPFGHB6pHYFxdIJVyHQ45I9qnRvvWYtecZ+iSKgeRbZAVzhJUY
         CSJLSYmET0m/Gku53AXIspleUfM6lJl21kg1ZCkwzKNzIcQkdlxqzW9+W2dRp+G53rwq
         h9lJ84DyQT6KrJF47chh5DUwYIMJ6+mC4iN15wTBjnkmK1qkAgqkX4w/vhiKITjuFeiP
         Qaaw==
X-Gm-Message-State: AB4q+uGwEi6RmcazGmir8F0Mc4H9xfWAmIR017CrbZ8HZJaCElVDSr7e
	8OQVkhEg7KtjiAo63JTYwO2sIdf9hIkW57871cf3NiPrSs/PPJO6hYian3BeunSpy4NCOe9Np5L
	DqCXraPIyZ9YQP98B704U7wvolx/h0V/c4U2PKDJ2m1l3TR0I323d4MpX9kDSHd8dnPw2
X-Gm-Gg: AZFdTZcXiB/YsU/ojnf1ctci+COtfKm+Y8zvd4B46wWgz1NpgOPLnUmEBMa1MA2PtnB
	1QA2DaKeFxOQWALJX64PIFQuBlMHa1HPJvtr4wlXlNjgGkccgbxunmRis0p6TkPVFlrIOso7Zh1
	zhSZrQoj7jcbqSWw+XpPJBu3eU2+drIQ6TeFApKB1pVYyJsb+6j7koX9nMaOgHSyedVcJRnKgKe
	pLV7R7F4rJ8gmxK+QashhpTj95uq20E7qsWjDE5hTnaKM0q1Iw4EPqoHkln6UrVK8vieLpnT4xE
	lji2s0Al6Dd+QdkbGlLsmM956BsSuMBGrWf7HsSTMI4BVGcgoN87oSkP3yjDScB6FjREYBuXXON
	+j1FWDxgHPCciQMtNsiZwt25gIm2aaiLv+j4kKAhDlRv+S9gADsZj9pdWwnM0rwA/Lszrbp+Xjp
	hrSPiyMTECfgg+08PpElpkn656QfxFnl/qgZUb5UdmIJJgvlF0/x9Sf8CMv9E4ALzyNV2ULVH5
X-Received: by 2002:ac8:5d54:0:b0:535:eac4:47a5 with SMTP id d75a77b69052e-5603fe27cb6mr6200901cf.41.1797380799672;
        Tue, 15 Dec 2026 16:26:39 -0800 (PST)
X-Received: by 2002:ac8:5d54:0:b0:535:eac4:47a5 with SMTP id d75a77b69052e-5603fe27cb6mr6200481cf.41.1797380799045;
        Tue, 15 Dec 2026 16:26:39 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54027220bsm826334e87.4.2026.12.15.16.26.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:26:36 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 02:26:15 +0200
Subject: [PATCH v3 08/18] phy: qcom-ipq806x-usb: fix the SS PHY lane
 override field masks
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
Message-Id: <20261216-msm8974-usb3-v3-8-22f424155c58@oss.qualcomm.com>
References: <20261216-msm8974-usb3-v3-0-22f424155c58@oss.qualcomm.com>
In-Reply-To: <20261216-msm8974-usb3-v3-0-22f424155c58@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Christian Marangi <ansuelsmth@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2033;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=UoR+glayrXKR6ILxNYjXutLiehRmDeSU4RVS4R67/q8=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIdqpBpmgrykXHv79mF4uATXRGQx0o2ZKTSqsj
 5UH3UNb59KJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayHaqQAKCRCLPIo+Aiko
 1cJ2B/4tbl54gRAhmMMVwuXG0VMlgKd5oVoHKiIDeTweZ/Jn96HVFYE1+/mE5C2CG9cKtP/RYGa
 NH9ygl5zdeZFlX3G7qSmEH/EnkS0N8UBRxzAY9T6qqPutMF9g/AjPsSJUpkbeNV8pPBCXMQQMwc
 A7ykFjfEE4y+ajnxlFZgHMnXsiEnqOUuiQHJ9cx385NT6rt4lechRzo8WQ/pOv//w8/1Y4mdCh8
 8Bhe99R1yBH77enSeLivA+sdEk9FNGa6P0lT3drjv5ZOKBQOyMvJmCyZCLzj1oEDuYPHtcw2c3L
 kYVrcFL3JipRBui/03V15c84ZnZQx1J15iVRJMX2XacBaugw
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfX/kPcw+7bvmR7
 63gQQzikmCL/YACGTAVv5AsSBuE+yvUx5yE64n+XZMRCgD3EZd71P+m/uo8YQa9M06Rjgk1/GUE
 Xp77L41dJBbOnjvgfUsNaCQaxgDf7ZU=
X-Authority-Analysis: v=2.4 cv=W8atxhWk c=1 sm=1 tr=0 ts=6b21dac0 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=6sZ6Y-uS-SGwMHtcQZoA:9 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: 0Lo7WmTgBQw7t27d3PcR3FFwcXOXWjFZ
X-Proofpoint-GUID: 0Lo7WmTgBQw7t27d3PcR3FFwcXOXWjFZ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfX8kTywEp31MBS
 bR7XR4pzWJYqKfeMnSvYHmzLnjEsbzDa3pMPr+tXY+fefN8g3sjMvaDNKh2CnT7x1wnmsIy0Ecq
 5REKzx84Lh8gTz2/SkMN32y7llQvBPR7QQLG2G5uQgKeceMkMB8pK59pEmHekCo7e4Rc4awcKKD
 aNuPMT855ECgc3q3Re2wv3iWlxWfq05FgTNg2Wq4dBNWCrvNutu3R4ZVZmtA7DA5/6+pCcPaoT3
 DkO+Da9F/vO6YlZD5J83qmsj5IY3TPNExZH3msYou0ahYa4ojFhNwptnP6MUnF/0HvRn+3cXxZA
 Yy/0wYpkWu2TiL5y5h8O3eS2CVQFjP0RWnrXGk9MzYuWuAA4kRBwcENxqvG7uGtG5wNEm2Vu7fg
 qRYRoE1ty0X9u1vCd3EPg2WM9nur0Klx2E/mnLCkyNwvzZa+Uiwf7zyRj2uNJoschdNTr0AV6YU
 oygRHUtMoaJwt8K7ekA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160001

RX_OVRD_IN_HI.RX_EQ occupies bits [10:8], but its mask is coded as
GENMASK(10, 7), overlapping RX_EQ_EN_OVRD at bit 7. Clearing the field
drops the override enable that was set just before it, and since the
switch to FIELD_PREP() the equalization value is also programmed one
bit too low: rx-eq = <2> on IPQ8064 ends up as RX_EQ 1 with the
override disabled.

TX_OVRD_DRV_LO.PREEMPH has the same off-by-one mask, GENMASK(13, 6)
for a field at [13:7]. It is harmless as the amplitude at [6:0] is
written afterwards, but fix it along with the RX_EQ one and use
FIELD_PREP() for both.

Fixes: ef19b117b834 ("phy: qualcomm: add qcom ipq806x dwc usb phy driver")
Fixes: 260f99591c8c ("drivers: phy: qcom: ipq806x-usb: convert to BITFIELD macro")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
index e3b1e7a1666f..ede53e1de00b 100644
--- a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
+++ b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
@@ -87,7 +87,7 @@
 #define RX_OVRD_IN_HI_RX_RESET_OVRD		BIT(13)
 #define RX_OVRD_IN_HI_RX_RX_RESET		BIT(12)
 #define RX_OVRD_IN_HI_RX_EQ_OVRD		BIT(11)
-#define RX_OVRD_IN_HI_RX_EQ_MASK		GENMASK(10, 7)
+#define RX_OVRD_IN_HI_RX_EQ_MASK		GENMASK(10, 8)
 #define RX_OVRD_IN_HI_RX_EQ(x)			FIELD_PREP(RX_OVRD_IN_HI_RX_EQ_MASK, (x))
 #define RX_OVRD_IN_HI_RX_EQ_EN_OVRD		BIT(7)
 #define RX_OVRD_IN_HI_RX_EQ_EN			BIT(6)
@@ -98,8 +98,8 @@
 
 /* TX OVRD DRV LO register bits */
 #define TX_OVRD_DRV_LO_AMPLITUDE_MASK		GENMASK(6, 0)
-#define TX_OVRD_DRV_LO_PREEMPH_MASK		GENMASK(13, 6)
-#define TX_OVRD_DRV_LO_PREEMPH(x)		((x) << 7)
+#define TX_OVRD_DRV_LO_PREEMPH_MASK		GENMASK(13, 7)
+#define TX_OVRD_DRV_LO_PREEMPH(x)		FIELD_PREP(TX_OVRD_DRV_LO_PREEMPH_MASK, (x))
 #define TX_OVRD_DRV_LO_EN			BIT(14)
 
 /* MPLL bits */

-- 
2.47.3

