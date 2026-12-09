Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796806800;
	b=iIypAGp2gwUKdrvQHiuctOcJYSRmR66Ysq30aveZ4McEkH+tsqkADAdcAY+RHgYL4IVy
	 Z+sLgjqOI37kh56Pe4PK4y9ccHHT3QCtjOElK4ch/FQSBGeSCQEUiiZ6sBWYVcyV92eML
	 uBsSHtL/iwOiFbMv0DWdzPjfPeY2oAs3l8vGO5Ffo6QUsZXlqN18N4lxNPrSz+rd7IM7Q
	 Qsscv3yINae0T3HzubuRxmmYSmlym2KLVBPXgj51/+LQwlPdxyCUa65nHHH+2rfxUCo7+
	 P23T9ultKXhw7juHV+WHK4Os+yEaxA+hke1RTFUxCTaN8cDJShH6n3AfmwYI0ba0aCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796806800;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Z/JgePaEbFRIWGAMEqnb6WijGkPjG0q+FsG211GvyhA=;
	b=1UcrLyivdo/hJBQg3AKaiwiwhurl+s6aC2Ejt7gWHYpIURoJdVhgKn7DgJddkfeYjkpb
	 5FPj1JLDMvHGiRDhoMR7kHhxTW/8Ev8wh9MDdAhSmYjCHUSqldTxxb6zbwrV+Li/L7HSU
	 rXUJSIRlT+2SODZUd66TMJxrx64eeJ7EsEi+7lZwj+IsD5I3RUsyj9HGovLhZt/YYXYr7
	 uMohlKqqldfkhc2TwtQJb6M+jOrEkbPDIi7qJm2iCUpULuSEtFBBVopXBQFOWjXOrcZnb
	 1Y0AOn0AAkdu03j3ODl5V7s/oZrpya936L31lg95dY+qtOqW8IwVGEjh6K49SyWTz+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Sh/geO0I";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Qs0EHoLq;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E572606A31D
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 08:59:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E572606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Sh/geO0I;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Qs0EHoLq
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97aJp0568908
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 08:59:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=Z/JgePaEbFRIWGAMEqnb6W
	ijGkPjG0q+FsG211GvyhA=; b=Sh/geO0IRiyDtyNnoaBom5TFmdL820M3Ur8E8U
	hI2gYl9VU5YVDyTAOYaaqTWe0VMDBB45ybDYMxxge2kc10HJxp2XBSVtJOXHRYti
	EkxGf3Fu9H+jOV5tUDlOywx6PE++/gSFFNTUBRxHkofPMxCLnoxs9Bre1w0qgkBk
	Cd3zi49HJ2fTqnBD1ypsX4iCy0t76xT9PpisgCGHQohL2625KHQFPSywHfrskkwd
	3dRveilg5ZEzI8pzIOp2+LvyfAeS53M7zwb4K7Ek6AdDJzs+4rqDKgG232evlfgX
	gBvQuCmPUuJIt0chqj99zjGucO36SJMvk5RMHEMYR6lvXq9A==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerfh2hxj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 08:59:58 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cc7361c62b9so372399a12.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 00:59:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796806798; x=1797411598; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Z/JgePaEbFRIWGAMEqnb6WijGkPjG0q+FsG211GvyhA=;
        b=Qs0EHoLqtpJYfB52c7HUE0scoHOZdR5b9fNjHl/snqXvZaM1nLzm/lb9r/5NBaHMHA
         PiShyejz3LWAnIKFu08x+v1/TfLLBT5kwbyb3JH3Lz/nSGL/ut5+RHC/kISqU9qQ+1Of
         0ilbAkumSCoQFPbTfcfLWJoa5K2a1+ZB6DO3OSxYBq/JvzFKjgP1nR8hQ92pCV9oOOWy
         ew2fgToI7Blj+gVM7AIT6cEd02WYKnBbDqYmUPVaDYSukYEkbOkl2DFG38sjE5hqx4Hn
         evrNu/NfvuJDzQDrxcImmuwhpGFSYnA3JeUtOzECbrY2UYGFWZ1bkPLhgONFbhlmnhxm
         0snA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796806798; x=1797411598;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Z/JgePaEbFRIWGAMEqnb6WijGkPjG0q+FsG211GvyhA=;
        b=L6LgkY5yfncaT6YEAXatlmfEipEgTMXYeRs8Kcf/kAiIoFgRNgt3B2J2+lljFczvkh
         ZFFvgHayTnD03FVOqZw2U1y+iiaOa6N8bAAFIA1GtdYTJCJc4l/zUoBt0rOGkW9YLJ58
         STWMYn81eP8j4Xn7sCz5r5uAkcAsUkxcmM4tNp0A6UTPlGOzstrzimPejrTWLkd7hlzZ
         wwyEmEvqridfcKk7bxXkDAaK3zH8U3qVUvNbrZbbTOQOsiqY3LpJnSYXay74tF1UdxFN
         h5k9D+b+YlKa/K9lGoJtDRbWs7wAltUpykihQxJdhr+sdYcVVvi6zAl8H4OFt4u4uSGP
         wkyA==
X-Gm-Message-State: AB4q+uHSka3C1JhbcnWSwA2NWt/6vhBlvJCgrDuAGqNTYbTrlsKVWTHF
	zA/f/n8GasaSpSd/AnRAejR/QLOs116IhxFMeft1lGrLEAOBbaSgGQxxI2N+au9asJcz6cKPMQU
	rSdQyttHmfS77YnghgeAt1CQcRkcbLaErOgs0qfwBqXj19FKaePT4pIjbzhi3vkvKHVhB
X-Gm-Gg: AZFdTZd70bjQ+QRLDbXrDXzaOgZir1K8jRd/Co4ncPBk/hmy2FhXpinAtbLW8s7sBJx
	hvShV/wztFIz7kjAmccaF9PcZA8gUdr0RnA22hMcHELH9U4gy+lNYCPHckRHu8bcNPRubZKFYwT
	C54M590ncwmaKUzs7NLNnAUokH5CgtYFR2dc8XH0D2WHBR2T7TwY1JejyB6fWHVUYzHGqPU+Iy8
	SPr69OufGOHqbFjJ3ewXwBkeJ0WMEpOnuiDpU5sqvhQvOrMaEaigRpb9tl0XIPin609mZdxdVhU
	w4A8BmbB4n9wmQh7D8hyZIzJJg9Hri/r9sXkSBOAwUyk1+wfiHZmL0uK+gyRdG51EUFY2fD7HGl
	ZqY2rL8LEo/+HY3dNZEAW661PgjIBetaKdvBu2SHdq+aL2FuYF65+XaXG68lIDUH3Fd/MM83Kyz
	P8
X-Received: by 2002:a17:903:11c5:b0:2ef:ed4d:d694 with SMTP id d9443c01a7336-2f42c33f112mr23224375ad.4.1796806797755;
        Wed, 09 Dec 2026 00:59:57 -0800 (PST)
X-Received: by 2002:a17:903:11c5:b0:2ef:ed4d:d694 with SMTP id d9443c01a7336-2f42c33f112mr23224135ad.4.1796806797259;
        Wed, 09 Dec 2026 00:59:57 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b5932sm11963775ad.12.2026.12.09.00.59.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 00:59:56 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Subject: [PATCH v7 00/11] phy: qualcomm: qmp-combo: update DP PHY PLL
 programming on Glymur
Date: Wed, 09 Dec 2026 14:29:23 +0530
Message-Id: <20261209-glymur-phy-v3-v7-0-f4fbde8755a0@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAGwYGWsC/3XO3U7DIBTA8VdZuPYsfBRovfI9jBctPayYtUxoi
 c3SdxdmdMZqQkhOcvjxv5KIwWEkj4crCZhcdH7Kg344EDO00wnB9XkmnHJFa17B6byOS4DLsEI
 S0CltKk15bztO8ptLQOveb97zy+ccl+4VzVyQsmGDH2EeArZ3V3P20zV+spAYMNCmbmgjJTcSn
 3yMx7elPRs/jsd8FW1wcfZhveUnUX79Kq1/leZDoUYtDOZkJdTeK8GpuiMN3SFVRqzlHCWTVIr
 6H0R9I4zuS1RGmGV9VpRs1V8l27Z9ABdlnyCbAQAA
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
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796806790; l=6044;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=egNUSdGlwvHN74XI0T0LA6AvijonTLr6U4LMDkaySfA=;
 b=K0sE8Sw5bULb+s47vjfgNbKS84k4DDdIyVyIqG+wm3UcJC7GDhvZdj4xz63a7VwroLba66EEz
 hIYDdxI1FvqCpLRZSMiFDCWZPznyc0xSLn/lJn+jFGR9eZt57vESz2P
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzMiBTYWx0ZWRfX4vgKd+vN9z7B
 M8AaeIZ6iYgkumZBWo7/K9HulaWk8i6hagkxwou/luDaXesnnRMPZB5XW8uKWvwWXSHAV5dNZRX
 UVee90RHf2PgYg3TfygVXI72R0BVPTQ4vmn03vrl2nX1J9712PQysniG4BI3vV1fIffSL6cw5C9
 wx3BppP5YPITHY3tH8znHkjDFZT3bweoXJOietnv2ThgztpSL2QRLfBfZx10X/uc2unD4gf2MrU
 NyooaNlKIE9FlKqnGfspDxRmNyZ21xrQ5FMVLBZVxOP2DnnyYacXu2P5duiJ6jtsnj6HtCXKjL4
 wTM9IZ1iqTGyRrWGQinPXvjLzvPrjwEaDBa7SV5a2ZkooebnlxvbFOxe0Gn7e7R7VbjK8v9XchD
 nS+KyMYFn5Gk13ID7s6zSFmfgbUXIFzC3SPvVjEXJ0MfFru8wmiMT/V0ZEF99Tu2garWOWccFVh
 iWSP7KUlCCAtdi1w88w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzMiBTYWx0ZWRfX7KHbF6FV4WpF
 OSLSKnWa0C0o8I6t9vVve7HT4yUAURqSTIcL1PRNJNAEFdn4A3LSC+Nrej45S6cb2bu2yelbPmQ
 5wYIYvb0j0+iZgBeWeUcezJ7AY2vFv0=
X-Proofpoint-GUID: Y-BqYMBOuUgaRU7nhLmkTWCmrsIdvy9J
X-Proofpoint-ORIG-GUID: Y-BqYMBOuUgaRU7nhLmkTWCmrsIdvy9J
X-Authority-Analysis: v=2.4 cv=Wv++otfv c=1 sm=1 tr=0 ts=6b19188e cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=bC-a23v3AAAA:8 a=xD6p01Tg4BUkAB7hO_sA:9
 a=QEXdDO2ut3YA:10 a=bFCP_H2QrGi7Okbo017w:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 spamscore=0 clxscore=1015 impostorscore=0
 adultscore=0 malwarescore=0 lowpriorityscore=0 priorityscore=1501
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090032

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

Changes in v5:
- split two patches into more logical chunks.(Mani)
- Add proper Fixes and improve the commit message with rational for
  the change.(Mani)
- Fix the 2-lane DP that was broken in v4.(Oleg)
- Link to v4:
  https://lore.kernel.org/all/20260908-glymur-phy-v3-v4-0-ff22e5150538@oss.qualcomm.com/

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

Changes in v7:
- Rebase on next-20261207. 
- Added dp_aux_cfg1 and dp_aux_cfg2 for nord_usb3dpphy_cfg
- Addressed the sashiko comments.
- Link to v6: https://patch.msgid.link/20261028-glymur-phy-v3-v6-0-1f1d2e565a66@oss.qualcomm.com

---
Nabige Aala (1):
      phy: qualcomm: qmp-combo: Fix error propagation in qmp_combo_dp_power_on()

Ritesh Kumar (10):
      phy: qualcomm: qmp-combo: Add DP COM v8 header and fix register layout
      phy: qualcomm: qmp-combo: Update DP PHY common init tables
      phy: qualcomm: qmp-combo: Update link rate specific DP PHY tables
      phy: qualcomm: qmp-combo: Ignore Type-C orientation for Glymur DP mode
      phy: qualcomm: qmp-combo: Add hardware-specific dp_aux_cfg2 and dp_phy_cfg1 fields
      phy: qualcomm: qmp-combo: Add v8 PCS-level drive level tables for Glymur
      phy: qualcomm: qmp-combo: Extract common DP PHY init sequence
      phy: qualcomm: qmp-combo: Remove VCO_DIV programming from qmp_v8_configure_dp_clocks()
      phy: qualcomm: qmp-combo: Add per-link-rate auxless/LFPS and drive level for Glymur
      phy: qualcomm: qmp-combo: Fix Glymur v8 DP PHY init and configure sequences

 drivers/phy/qualcomm/phy-qcom-qmp-combo.c | 354 ++++++++++++++++++++----------
 1 file changed, 243 insertions(+), 111 deletions(-)
---
base-commit: 065bc586f60ad077f3887e9d1ebf3b8b9600aecf
change-id: 20260824-glymur-phy-v3-b67c4702dfb2

Best regards,
--  
Nabige Aala <nabige.aala@oss.qualcomm.com>

