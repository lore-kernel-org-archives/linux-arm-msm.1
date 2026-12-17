Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797512247;
	b=e015eFYrfPbt5aE+Qd6tpkhn13mzUhfpShIJ8LkbYbpSJwJmrK4vRGoPbXjfea6KuIbi
	 OOMPC3EkZbxvCEDAwUQtXhOb1LoxGC5rXWLqyeuqauIwS9nbwbCkYbp+IwT+K633rxO3N
	 kRulxfUxGA33cptttRp1GQwMvAm29lifKpKzQK9H7h1mpD4KR34E9grOwYJoTV3AK4m2C
	 wNGeTjG/9wd/d4adR755FIvu7mPOcCnwqPxrh70d/R3O7Wzb8Pv/89lwpm9ipHGs1keF4
	 D9iezcyJcFmCDUqRn32zp85TdiW5n1gG7I0lgvyACzeHDMu3GscJgaIwOXQUJ9kRS/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797512247;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=gNoCRp/Ya2enx73Ndhho/PuVGZrG3JQPr1KF8fex/BE=;
	b=SD9Dbbw+eGTVXRZy1456FCIXXMhqyv6lMgsa9SL9woH5IwnrnS1gywDsrnIMO8sDZHAh
	 BBcALrJQjfEniU3I2uQNGRTnx43d/8HEGOBAlyYNAzlwD8P66YHhFBtFgkD3i4IrDYlrR
	 0ynDSu4j3ykE3WJ/RbybPddUaqvvsNfM/aQnWfosNLn1DRX6qrj8xnlyqqxCCp635f3TQ
	 rPgro2OD9tuhNF8YAhZygW6Wmw17xVdGzWthDv61wtVtB7bre0jzZpgv1Mmhzr+KdubSD
	 QzTGfiF0RxF9RmpLU7xjF5XKKI3aLWLWQRAvuSByUjrKa29Mj2nffX5lZX43ULZZzbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DwaM38cQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fFGWsXLb;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8DB5606A31D
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 12:57:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8DB5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DwaM38cQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fFGWsXLb
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQqLW1023038
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 12:57:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=gNoCRp/Ya2enx73Ndhho/P
	uVGZrG3JQPr1KF8fex/BE=; b=DwaM38cQhht8InUNyzrJQYZgxiGEMONNurkPqd
	4syp0KgfPZmYq/GNIRkrh8tRDzWVNY2d5fwrM2Vs3qmeK7u5a4cPKZ/zSKX9R7e2
	ZybhOJW17ab0eZfZRlNOEMpm9TDqVIdJULnLOo1z2ebNtNT+/zlWLDvTJ+JkVlkc
	j5P8NF3he0on/gyHN1lTZAqIRdadKmI58zA440b+IlVn4vkpOODR1QP8BRrsWH8o
	3rhiJaYOJybMNq6ry1wMbZIPTJFQN2qoOqzarOJ+UnYyz/cNHPJehcEE8+wURPO1
	dL50hKAvSp2GoxmeaYn5XKle6CtDoCkRJLIVlXA2t/IpEvJg==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm0nn3mgx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 12:57:26 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cdd9fa2a558so680678a12.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 04:57:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797512245; x=1798117045; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=gNoCRp/Ya2enx73Ndhho/PuVGZrG3JQPr1KF8fex/BE=;
        b=fFGWsXLbb6JFKVKUg5YwQ6KxloYY1lbY5ck1fntQtgQMPBwGsN/FEA167P07nK0NFF
         YB+j+Ivj8fJ+J0+3H1eowywNRJuuQymqDzGKXtq5SI24cDY1ONKVFONvy70NGKid9VqT
         lzgGw1Au7tE0U1JL3EacH4EMWs8OK4XonybZLAeecxwVCLjHIs5v3pA4l/LeLxUJj467
         U6VjrIudNKkaczHdta6OAHr6mar17fV7NSKXcPZ+vFdjogFHBQ6PhjZeveJADQSa4Ybu
         bXwn5VFC8UAXuLYYxYVamjnUD6zSbNh2bYyNSB2+Ku98j/pmb6S8re063YGdDfbEMeHH
         VP/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797512245; x=1798117045;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=gNoCRp/Ya2enx73Ndhho/PuVGZrG3JQPr1KF8fex/BE=;
        b=QV5niTfkpaNhELmkSKMjt5uPjukBYKSxIJJe59MvjoCXEuA5/ZF+Y/ujqTU3WWhQWq
         NvFq/tWV/jWbg7+yDcmFzSeRfhrZnPobvSHCL4mf8Pnk5p0YNAjbleFjBB2weoYA1aI7
         gSzDogqTUKuVdrrZjiR1VvrHK9V8+thyQd/HO4+aM5P7oCVAJHKMYydetfG6Atbad3R5
         Ouy+mjLRYZSaGMDaDeV9ENp8F4XxRmy+T6wvpQcJRbxXMkt48FiH5znUwtvBmuaPoL8w
         kNgvRqkR6Fh4fGKEg5EiahAotvz4898/LqBq700p2HMKk0jFuKsO6InD7XWq8VbOt+XG
         kQJg==
X-Gm-Message-State: AB4q+uG64DrXCuFbkdhM7m6Lal1y2PHrXJ5LywJ/G+To6OxOvdrWa5Gc
	aGwCmFn2WAlPtTtIGvqZTURm0fgJE/jJ1uZ6wFzISknTVMjRrdaNAaws0gsYeIF02Mue4LAV5qW
	++RA5gg/1RiROXRHZ3K/C/UMIz5kepxRoeJ6LBaNZwf0QNCAmVr14Wr7mShyP/CxUfd8Y
X-Gm-Gg: AZFdTZdVvIE9YHjTw/RoX6b9NU8f+LyYWiUVAWNqAJTtl5BDqek7gdLwRM/WK1QFRiS
	bNGgFZHWBIWVRp7OPwPcI3fzW5hMqI3zhNDygnzCx2iAPWtJicnZ5iWuX9spMMt0HBGDJXdQfQI
	HnyJlm9OXIvwMxzXjAZ6hDbOf3LiVgGQw/01ZH0PqSafxrT7beeHX2f/Fx8kNnCfABIhlbYexLf
	RLDYqWOXa9MlsomNTU3Ix6cSRFzvfpu31sVDXWZf85fCuvpvV91fCwLTz6At9K8MCSnoAQo0hk6
	nuClsQM2ILrQJjdlwExRHoFm3OFDJy75B1vgslDxTVcWrAs59xpPqUe/zqXMA+8P9MZS1xEmxLT
	BtJ/VDbCoy9PL83ax4vSmDfvVfMZbveL1DKPlovPgaBx+3lYmvSZSLjJiKS2ZVqnNANFmkXdXPH
	PRHfG7q8HmJ3E=
X-Received: by 2002:a05:6372:45a5:b0:424:5f63:c631 with SMTP id adf61e73a8af0-429e8d98519mr1801507637.31.1797512245320;
        Thu, 17 Dec 2026 04:57:25 -0800 (PST)
X-Received: by 2002:a05:6372:45a5:b0:424:5f63:c631 with SMTP id adf61e73a8af0-429e8d98519mr1801486637.31.1797512244800;
        Thu, 17 Dec 2026 04:57:24 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf68d5esm6009495a12.12.2026.12.17.04.57.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:57:24 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Subject: [PATCH v9 00/10] phy: qualcomm: qmp-combo: update DP PHY PLL
 programming on Glymur
Date: Thu, 17 Dec 2026 18:27:03 +0530
Message-Id: <20261217-glymur-phy-v3-v9-0-d3562462dfc1@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAB/cI2sC/3XO3WrDIBiA4VspHs/i/0+Pdh9jB9Fo42hip0lYK
 Ln3mY4tJVlBhA8+H98byC4Fl8HpcAPJjSGH2JVBvxyAbaru7GCoywwIIgIpwuD5MrVDgtdmgiO
 FRkjLJCK1NwSUN9fkfPi6e2/vP3MezIez/YIsGz7FFvZNctXqSoIfXRs7D0cMMZRWaaQ5J5a71
 5jz8XOoLja27bFci9aE3Mc03fNHuvz6W6o2peUgqJyk1pVkQcXeW4JHtiIa7RBWEO8JcRxzxKl
 6gog/BKN9iSgI9rguiuCVeFYiV4QgvUXkUsK8qZ2SnFfoCaIeECy3iCoIQ8xorg2rEf0Hmef5G
 12n2tYlAgAA
X-Change-ID: 20260824-glymur-phy-v3-b67c4702dfb2
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Wesley Cheng <wesley.cheng@oss.qualcomm.com>,
        Abel Vesa <abelvesa@kernel.org>,
        Bjorn Andersson <quic_bjorande@quicinc.com>,
        Johan Hovold <johan+linaro@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-kernel@vger.kernel.org,
        Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>,
        Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        Nabige Aala <nabige.aala@oss.qualcomm.com>,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Jeff Roach <jeff.roach0@gmail.com>, Luke Macken <luke@phorex.org>
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797512239; l=6598;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=eT/fgA8d7gZueE6bg0c4YJWHkjsT8kbqM0lxm/RMBRU=;
 b=QSRqBJ813w5H4QoOzsx4YmMH8/rOLgkklB/hzLopv33NLCVZwdqgXPnqKd8LHMNHOx2H1xmQN
 D3MUzcz3QXTD7dMZgT6fSbCyMYMCDwdpiYaEIaoBM+RHl5ZDRGQxXBi
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-ORIG-GUID: NreXr1iPnFBBsZX3_zbYVcjv6LfZgMxu
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1MSBTYWx0ZWRfXzWwBr+MmWmAk
 ERcjd255xbDVj1ISKL8y0ewzmAerJ2HXd+1Tyey79jlT9XhFGXabia5Ffc0YlB+RQq3yEoKxCsX
 k19YLziYX74govGUJiLY9k1NqxpKKBnmibhjidIf50A6kdynuPMtjUTeOTpYA/W0dlJrVFUMS44
 d9DyhKWAHMPEBLNoH9+05ntHARlaaHC22ujGepPTY3dV+Fxvm2v2YwtZd1a/cGyTX9Wv38b0OSO
 lAm+R6cAEKhhixiNAf0TxKvHq5edebTayT8X1od+IUCtInaBiZTR3g0+3GQaYUIK8LUDffT43Vu
 jZw8YvpGNacIPtvAHpZeQZeoN5K38kC3GASs/KkAM8V35NDG6VflwWpiQ6wscp3U8YDprd9vIBn
 zpol4GmUvx6YIkxzq5nhuiBV9uPrUu0G3k+T5EYUCMezzFuc+TOrbVuFnwjRQrt6it6LnWDlsSV
 OU9iUtz5jxcgMBVhnzA==
X-Proofpoint-GUID: NreXr1iPnFBBsZX3_zbYVcjv6LfZgMxu
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1MSBTYWx0ZWRfX2RkgdcGMtl+S
 a7/WKAg9LH2QGzfJU44RCI+Yk1H+tdQ+VJo3OwuDzW5+GS+IYkOwxzzgVNy4bdyZYBT/lKE2g4q
 EGy/pjI25fn/ZRD+3h3gjbzvCsxj5SA=
X-Authority-Analysis: v=2.4 cv=a9KlZkSF c=1 sm=1 tr=0 ts=6b23dc36 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=-x5z6KlyJpaf0giz2FsA:9
 a=QEXdDO2ut3YA:10 a=x9snwWr2DeNwDh03kgHS:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 impostorscore=0 adultscore=0
 suspectscore=0 malwarescore=0 bulkscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170051

The existing DP PHY PLL and AUX configuration for the Glymur platform
does not fully follow the Hardware Programming Guide requirements for
DP over Type-C, which results in DP link bring-up failures.

[   38.158644] [drm:msm_dp_ctrl_link_train_1_2 [msm]] *ERROR* link
training #2 on phy 1 failed. ret=-110
[   38.160656] [drm:msm_dp_ctrl_setup_main_link [msm]] *ERROR* link
training of LTTPR(s) failed. ret=-110
[   38.167330] [drm:msm_dp_aux_isr [msm]] *ERROR* Unexpected DP AUX IRQ
0x01000000 when not busy

Update the DP PHY programming sequence and PLL-related register
settings to align with the latest HPG recommendations. With this
change, DP link training completes successfully on Glymur-based
platforms.

Fixes: d10736db98d2 ("phy: qualcomm: qmp-combo: Add DP offsets and
settings for Glymur platforms")
Signed-off-by: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>
Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>

Changes in v9:
- Drop the redundant QPHY_TX_TX_DRV_LVL write from "qmp_v8_configure_dp_tx".
- Link to v8: https://patch.msgid.link/20261217-glymur-phy-v3-v8-0-404b959b4d03@oss.qualcomm.com

Changes in v8:
- Addressed and fixed the correct sashiko comments.
- Sort the changelog in reverse chronological order.
- Drop the commit "phy: qualcomm: qmp-combo: Fix error propagation in qmp_combo_dp_power_on()".
This change requires further modifications and proper testing and will be submitted separately.
The remaining patches are independent of this change.
- Link to v7: https://patch.msgid.link/20261209-glymur-phy-v3-v7-0-f4fbde8755a0@oss.qualcomm.com

Changes in v7:
- Rebase on next-20261207. 
- Added dp_aux_cfg1 and dp_aux_cfg2 for nord_usb3dpphy_cfg
- Addressed the sashiko comments.
- Link to v6: https://patch.msgid.link/20261028-glymur-phy-v3-v6-0-1f1d2e565a66@oss.qualcomm.com

Changes in v6:
- Drop inline unncessary comments (konrad)
- Fix QSERDES_V8_LALB_CLKBUF_ENABLE value for dp_tx lane from 0x87 to
  0x8f in qmp_v8_configure_dp_phy(). (Konrad)
- Simplify qmp_v8_configure_dp_phy() poll sequence: drop the redundant
  intermediate error check and the second readl_poll_timeout() on
  QPHY_COM_CMN_STATUS; return the single poll result directly. (konrad)
- Replace mutex_lock/unlock pair in qmp_combo_dp_power_on() with
  guard(mutex) and drop the goto out_unlock label; use early return on
  configure_dp_phy() failure instead. (Konrad)
- Link to v5: https://lore.kernel.org/all/20261001-glymur-phy-v3-v5-0-3848c2615d5a@oss.qualcomm.com/

Changes in v5:
- split two patches into more logical chunks.(Mani)
- Add proper Fixes and improve the commit message with rational for
  the change.(Mani)
- Fix the 2-lane DP that was broken in v4.(Oleg)
- Link to v4:
  https://lore.kernel.org/all/20260908-glymur-phy-v3-v4-0-ff22e5150538@oss.qualcomm.com/

Changes in v4:
- Split patch 4 ("Rework DP PHY runtime configuration") into 4 separate
  patches to address review feedback (Mani)
- Add named constants QSERDES_DP_PHY_CFG1_V456 (0x0f) and
  QSERDES_DP_PHY_CFG1_V8 (0x2f) for the DP_PHY_CFG_1 magic values;
  use them via a new dp_phy_cfg1 field in qmp_phy_cfg (Mani)
- Set QSERDES_DP_PHY_CFG_1 to 0x2f on Glymur instead of 0x0f (Konrad)
- Update qmp_combo_configure_dp_mode() to ignore TypeC reverse state
  on Glymur via a new dp_mode_ignore_reverse flag in qmp_phy_cfg (Konrad)
- Fix ignored return value of cfg->configure_dp_phy() in
  qmp_combo_dp_power_on() (Konrad)
- Make AUXLESS_SETUP_CYC, AUXLESS_SILENCE_CYC and LFPS_PERIOD writes
  in qmp_v8_configure_dp_clocks() rate-dependent (Konrad)
- Remove duplicated LFPS_PERIOD write in qmp_v8_configure_dp_clocks()
  (Konrad)
- Make LN0/LN1_DRV_LVL writes swing/pre-emphasis level dependent via
  new qmp_dp_v8_ln_drv_lvl_hbr_rbr and qmp_dp_v8_ln_drv_lvl_hbr3_hbr2
  tables
- Make 2-lane drvr0_en/drvr1_en values in qmp_v8_configure_dp_phy()
  depend on the reverse state (Konrad)
- Patches 1-3 are unchanged from v3
- Link to v3:
  https://patch.msgid.link/20260828-glymur-phy-v3-v3-0-8e73ce7c4636@oss.qualcomm.com

Changes in v3:
- Split the monolithic patch into a logical 4-patch series (Dmitry):
  - Patch 1: Add DP COM v8 header and fix register layout
  - Patch 2: Update DP PHY common init tables
  - Patch 3: Update link rate specific DP PHY tables
  - Patch 4: Rework DP PHY runtime configuration
- Improved commit messages with detailed explanations for each change
- Better separation of concerns: header additions, table updates, and
  runtime logic changes are now in separate patches for easier review
- Link to v2:
  https://lore.kernel.org/all/20260721-glymur-phy-conf-v1-1-7c8909552c5e@oss.qualcomm.com/

Changes in v2:
- Use the DP-specific v8 COM status register definitions
  (DP_QSERDES_V8_COM_C_READY_STATUS and DP_QSERDES_V8_COM_CMN_STATUS)
  instead of adding new N3 USB/DP variants.(Konrad)
- Drop the qmp_v8_combo_configure_dp_mode() implementation and
  reuse the common qmp_combo_configure_dp_mode() helper, restoring
  orientation-specific DP_PHY_MODE programming (0x4c/0x5c) and addressing
  review comments regarding DP_PHY_MODE handling.
- Include phy-qcom-qmp-dp-qserdes-com-v8.h for the DP COM register
  definitions.
- Update patch author to Ritesh Kumar.(Konrad)
- Link to v1:
  https://lore.kernel.org/all/20260419-glymur_dp-v1-1-ad1067a8e8ae@oss.qualcomm.com/

---
Ritesh Kumar (10):
      phy: qualcomm: qmp-combo: Add DP COM v8 header and fix register layout
      phy: qualcomm: qmp-combo: Update DP PHY common init tables
      phy: qualcomm: qmp-combo: Update link rate specific DP PHY tables
      phy: qualcomm: qmp-combo: Ignore Type-C orientation for Glymur DP mode
      phy: qualcomm: qmp-combo: Add hardware-specific dp_aux_cfg2 and dp_phy_cfg1 fields
      phy: qualcomm: qmp-combo: Add v8 pre-emphasis table for Glymur
      phy: qualcomm: qmp-combo: Extract common DP PHY init sequence
      phy: qualcomm: qmp-combo: Remove VCO_DIV programming from qmp_v8_configure_dp_clocks()
      phy: qualcomm: qmp-combo: Add per-link-rate auxless/LFPS and drive level for Glymur
      phy: qualcomm: qmp-combo: Fix Glymur v8 DP PHY init and configure sequences

 drivers/phy/qualcomm/phy-qcom-qmp-combo.c | 355 +++++++++++++++++++++---------
 1 file changed, 249 insertions(+), 106 deletions(-)
---
base-commit: 065bc586f60ad077f3887e9d1ebf3b8b9600aecf
change-id: 20260824-glymur-phy-v3-b67c4702dfb2

Best regards,
--  
Nabige Aala <nabige.aala@oss.qualcomm.com>

