Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839373;
	b=gWf3PVXLi5PkVPk+n+ULEn6xmq4vbIbSI7Qd1vJoQKtcj0SRS9uJKR4mahCYLgRry5Lu
	 Lpms3vY/Ov5NEoVAMGZ4nEwIwN2PQdnWaJLyGOULVGNY8J6KZQKz4vQyTnIP15ZEjIbXy
	 DLjVM05MFV8iMFBSQSMt24rAZtljsmqf45aIwnygeNgj1w+0a+bCt4leC9R2lA6fh81hp
	 eXT4ZmGariRzJLApNrZ0A4DA6wKY9wbBpPB25I5gdaROzMqCwjcPbyCSFmL4eeyltwzNl
	 rHWtOaN7I0E0/7fXrXDICLOq/Hcijeh+FIkwrKko6ZkA8LhfriU9etpKdmleCx3xdkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839373;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=lAf997VfxpA1mn/RTGmhoKSY5gwnaTCk9+IKps2k0vs=;
	b=5tuosm02OwW8V36j7HWWIHi0GNMBB9TUtA9s+B1uQNR1XCZRoCqRW5l4twaHazd6itnv
	 ENNWnW32CPlDBDa68O/h5Af/8hbbTLB8cv6WHmWQxmRuLgMYxXgjEEXJRjmQ8+bPuI+jA
	 e1I/BsumObSdBsraDRCPs8nYkkLTBSWp86qFHD48oYRfWX5PhYr9C4MpgMJ3z20XlQD1J
	 00U4vcVJ+HFgd8CynYfHx+gS4jF2d4u+n9HYx7P8dwt+CIiRevrJPsuV+0HdxSbTcD6cu
	 Lpx2dNSvprszAsufzdbXToxeZrcJWHT6vR3yMjygD7qmDHjtBVy7ckMK5q/1gOhCl5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OhIlsVzI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="UXkG/2ma";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A40A2606A31A
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 07:49:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A40A2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OhIlsVzI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UXkG/2ma
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL7YnEN4061365
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 07:49:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lAf997VfxpA1mn/RTGmhoKSY5gwnaTCk9+IKps2k0vs=; b=OhIlsVzI7B7dp3Df
	IKptUO83yWlGxhoqZaOJkDBnCQYwN5z7qfDkU+ilgO2jTf/K6i8C+tQ6+sCWdCnf
	inFXFQQdTYB/8mENoFYbY4Jwuua1FFxIN2SCEk+ucibnWOOzSVdOPpRLJYD8OZ9v
	qvhnBBA8cog9+28erh55BhJ/fZyG6QqSJ+uNOpOg1ZkiqGmZm+En4qzxeHYvLzYL
	N3/MMrkPxndmuTiCcAiwJlZcy1SbQgpwdsCFkir2TmxXUc/YQORFKPs7800u1wZD
	auWzJHn8qvT76SdOpFZcBKMxo4xNK2Di/IlBEQWsFsyiu3Kfa6kSkQLLolsRtpfy
	aVjWXA==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpyuj01fq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 07:49:31 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3bb93a6b92eso565907a91.0
        for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 23:49:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797839370; x=1798444170; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lAf997VfxpA1mn/RTGmhoKSY5gwnaTCk9+IKps2k0vs=;
        b=UXkG/2mao4r1DzAbJm+plpkq4kMkozOLtcMP3AZJ3DJKiSaHrIoGltFKJrqIgNsKWZ
         /ynj3/sVqr5sv1tTEiXL4ho9XybpsHNG4MPsnHwqrtsKmYNll73+/2xIIABfUXxcau82
         lbYO7OrkiJKeJyqtQkkX4FGJr48KAwCVKdhhfLeP4qzXRTZ7S3pcS92267nI6cpNMrD7
         b5Qu17Qm88zxWKaMxod+HG0/6XBHBAPIWbZ4cLFEBZCnXDW1ui7vymcIKDvMJLcQv3C8
         7YCW4zlvdn2Ek2jJPmMMtc6a040MgNlDcHpIsG2mM2boR0BpSFqCY56UAAKnja7gw11s
         3yHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839370; x=1798444170;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lAf997VfxpA1mn/RTGmhoKSY5gwnaTCk9+IKps2k0vs=;
        b=fbjDMyGPMguQYYSSghC+8WSDQng61ulduT/eNBGEuGPXcR3Fk6o/aDGsTK1tRYeRIZ
         FP5UppGcEmOVnRfYfBcotx4eorSDRCza/0zcQFPvMQ/2eqj0edRxh7HHRl0Dilg+ytJT
         U0j/R4WQArABY2U9BSYBsAQa/eBcJ23OmeQNO1EChYuWfbv1RM5hupMce0012ZlME282
         cGZqJbNHqct97rl493rMasAX7l6G4Y0AfDd9pN4BbHwOM0Db+WIwPspebXmAFXPFvSUO
         Cfa08ysdPbeirhO8TLa8oqvPGHs3o094LkSMVbCNqnABeZS8QW5KkteCM00K5vMLZ6Ki
         StjA==
X-Forwarded-Encrypted: i=1; AL+hErEKYmBk3yXKnMx6HxZDzNwuNuciHstWwiK07yTA4BjGLy+cXtnnX3nqndOfB4WTPESJegLmDkxlfdCwWIH6@vger.kernel.org
X-Gm-Message-State: AB4q+uEyIZh0yoKJJsVBrxQIOea4iAHZVf6y/baMSdljg/4dv6eYklre
	OJGUzcn9Zasb9SmMKzigObEumnIsDPauIvq1Ma8+UHRDnGSGplpLxnA7Dg0UL8GUHHf8NEqAfMY
	Ail5VL3UdcarZUD2wmWXqi4u5FCObsmGVkcrqwqMli1gK23pyJZdrFiaIom2sOOYYY3Qi
X-Gm-Gg: AZFdTZdXSAdIv4yjA9LAjljlRz3H9HzH4wScoiNz+cSxfpfJ11yDi4o0Lk/cbjuyF90
	bjYVv5H9/SsZCkgjERSmqmzy42Af3IvmAV7LGGcxj0c3WOx9MHeQ4HIdS0gCOLcHsdIVFxrv0hC
	GqoG3KS4vh+EtFl0wnyPQbgcgY3Nll54LdZCETKIgDNGtUX6eJBu9Vn4JIKZ793ABgqiZftc3hN
	1ym6fMa9s/UJvtvkkk+d+fwZ0Y0+7aOnYgQeybvT/Tl7Jtizx0U8DJAKwStibm4jiL0y8X3qs48
	iUfETi0mQg23tqmDlUXLKrKxTxRhqZsINC885nEuF3WFagcRKX7bdXhUtboV9Atg4FwXNhyZ8em
	iYATnRn9TJLY+hFuZR4ijziileQ85MiLF9iVbnGs3SOImfYeV0TQgUXUhl91oqSDLlcV9KwuQvr
	RbUuET+S2/4aIbEQgr
X-Received: by 2002:a17:90b:1c03:b0:3b7:e592:9817 with SMTP id 98e67ed59e1d1-3b9b3afa156mr4626947a91.34.1797839370418;
        Sun, 20 Dec 2026 23:49:30 -0800 (PST)
X-Received: by 2002:a17:90b:1c03:b0:3b7:e592:9817 with SMTP id 98e67ed59e1d1-3b9b3afa156mr4626923a91.34.1797839369927;
        Sun, 20 Dec 2026 23:49:29 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f712e37061sm25892895ad.16.2026.12.20.23.49.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:49:29 -0800 (PST)
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 15:49:08 +0800
Subject: [PATCH 2/2] net: stmmac: dwmac-qcom-ethqos: enable FuSa uevent
 reporting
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
Message-Id: <20261221-stmmac_report_fusa_via_uevent_ethtool_reset-v1-2-bdf8ec3767a5@oss.qualcomm.com>
References: <20261221-stmmac_report_fusa_via_uevent_ethtool_reset-v1-0-bdf8ec3767a5@oss.qualcomm.com>
In-Reply-To: <20261221-stmmac_report_fusa_via_uevent_ethtool_reset-v1-0-bdf8ec3767a5@oss.qualcomm.com>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Cc: netdev@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org,
        Hongmei Xu <hongmei.xu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797839356; l=1138;
 i=hongmei.xu@oss.qualcomm.com; s=20260917; h=from:subject:message-id;
 bh=cQyjDHnkZQOnSBQym0wf0go2P0+ZQCaT2RHh/bi3jdA=;
 b=LSS1D6iLQgQjNy5TaUffXaW0rJGCg1W6YVTQQvl+0YT3AATvUNhMaUUQQt5DT/wHGuUV6iu0P
 /Qw61O9pNvTDqS70DuoAUiLmA4VHY6+/a42XGJS1SBBojEYjQlUANyf
X-Developer-Key: i=hongmei.xu@oss.qualcomm.com; a=ed25519;
 pk=8J3IzbyuOOHSwLvktng8AEQIdStEQDAGNCSOlkASmk4=
X-Authority-Analysis: v=2.4 cv=A4/5rKWG c=1 sm=1 tr=0 ts=6b28da0b cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=IeZn-EEC65Et7LrU5-sA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyMCBTYWx0ZWRfX7QKtDdBa5tFT
 12t8vqKfvX4j+iDjNiprzfpz4+e3hE/wowYNGs9sL4MvpHlvq+3PKIbw7sq6UMYyTIxj5r+tdpX
 Qzy2LTHPaI6XfHLoWkezMQqZ4u8zfQh3DIDVGoMy3I1wwUQv9Gpt3LBXUChGodPb8NFjBJ7dKlE
 flgKEwrI9ln8Ki5keLZ+Ok20pu8ox1I30VYdN1wXqwY5ata0AqyyXza+aNUq1PXe15B2I4qDRsC
 dtCPHvCAR1ahSaRy3EXkJEe0um/rV/YhUamlZI2ZNOQ3rGcDTCqvwd0FXCNr5biRdTxHBBjwSzq
 7h5Mpy8d4L2eFaLiAtCWOOjwQGQ9zNSpQPaYEQjN4m2vNabOMS/tI/j44MS6oSp6ukaU7KIY4vV
 MLubAgOlRv/BdpkRT13zEZnjMoKlnn4wwWBr2Cb/nQu8T9DIC4KA/1OHd4zFNhNt5QzYFMzx6Br
 1UYuVBTJTgXxO9qGrsw==
X-Proofpoint-ORIG-GUID: BQSldoKifehihJI6URl73J4wwv2swS9r
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyMCBTYWx0ZWRfX3udJJ9We9sKb
 Q9mDF/ZNISe3VSBEgYvEQXqT6VoQwszaBi5YW2YEAWLXqvMyuvHifSCez7pUlnbtL3e0PzXcFJL
 BY3jS00FpTjK7OQEaEN36UxD/noiygA=
X-Proofpoint-GUID: BQSldoKifehihJI6URl73J4wwv2swS9r
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 clxscore=1015 impostorscore=0 adultscore=0
 lowpriorityscore=0 bulkscore=0 malwarescore=0 spamscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210020

Set STMMAC_FLAG_HAS_ERROR_UEVENT in qcom_ethqos_probe() when a safety
IRQ is present, enabling the FuSa error detection and uevent reporting
infrastructure.

DMA-level and RX threshold uevent paths are not supported on
GMAC4-based platforms.

Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
---
 drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
index d24509a4b4d7..061991e9cf73 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
@@ -951,6 +951,8 @@ static int qcom_ethqos_probe(struct platform_device *pdev)
 		plat_dat->serdes_powerup = qcom_ethqos_serdes_powerup;
 		plat_dat->serdes_powerdown  = qcom_ethqos_serdes_powerdown;
 	}
+	if (stmmac_res.sfty_irq > 0)
+		plat_dat->flags |= STMMAC_FLAG_HAS_ERROR_UEVENT;
 
 	/* Enable TSO on queue0 and enable TBS on rest of the queues */
 	for (i = 1; i < plat_dat->tx_queues_to_use; i++)

-- 
2.34.1

