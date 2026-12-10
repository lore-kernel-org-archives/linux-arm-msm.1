Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796900081;
	b=agPwktSibZr0Z5lLlkbpnhc8qQ3ZHabt3flBJhhTbdWvzqdG5p8nf5vyYiQGbF7R523W
	 p2jiE5P1AwnfxQtcdGyqNF9Ygw+wec49KcsFLCNYOgjftuwvwcszFB53jB2TeHaYTVOUc
	 kop2zPv9bIWWNVd48wEsqj34GeeEsD0c5edqt9BEP7rnQbLMoVuS/tqHvoT+5w7wpen5R
	 07QoiPSe1BMkLfOhT31MFquOkW0XkYw2I1MLR9QDVBxykqk4l45td5ukvJykVhwO/znDp
	 5JCxSAeIZwSIQkRTHYkwSs68b/6vRM2P6/qMZQPGnzbVdFP9Js8BFM/UNTUhg4xQo6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796900081;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=4FTKOjpjqxbPIrAzsyoMQ1WkgT7f7jUK/8giPjjChIU=;
	b=XPqx36lKOjUeSxk6K9pcvMo0oPxrPo5hfAfbsaz0FK1G3vpiNgIbCkH8jZL0uNs08Bfp
	 HvdvKrXZhNcEJhXTKuOzWavCC+yh6yfuVZnCyc6nsgufUyBfQnlqxvJPH0Gk3UFXHvZiG
	 PPuaqLoBsdpUw96heLNjbPYtOH53JhUmFDVWnCyk8UT3TDUBe2XZItff3W8xb5Rbd05ZD
	 cxdjT9XQs1l9Cw+3HeAZ8e8cLi48G6Ryc353aBO8OVUc/71/f9+85x0Jo0OpjKyr2w44x
	 QBOfIgVF3zn117G3X27uqqVyfJ77949xeuZ1BCB3QzM2odDn9FJryHKSZfCxgknKpmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bCFOWo0+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TTUslYN+;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5055B606A325
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 10:54:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5055B606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bCFOWo0+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TTUslYN+
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA9I13D008979
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 10:54:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=4FTKOjpjqxbPIrAzsyoMQ1WkgT7f7jUK/8g
	iPjjChIU=; b=bCFOWo0+cjx6PL9d76lgO2jhT3TgTtNUpgsx9BNbe2R7J65MJ39
	e0lFX/ax+GPFiWedgLG1DucVDoTJ39xjQx1vaCvzbmQMGRs99NxMAB+eq67IzGOk
	Xs6Xt/Qvp5FCLE+FhUyBaLxaCf6gaS+9NKPf2Lt6vZp8l7GaR4CDUNBz9+PMsS2x
	WXOh7hgYAxS3lYKq3dKcfBl5VjMK0rWOyxrq8w13181RarcVrJSFBaDy0yIrDCat
	6+TZIiohu66vKLhIHDOeaGJb1Lb9JQpw6kTCWlnmjhdqamLXftfyMNMTh2GisWaI
	LM7L2TiJajdjdYmFoJ5y96v1Ga6UAvzoWRw==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfcg037bx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 10:54:40 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-ce1405fb451so1273910a12.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 02:54:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796900079; x=1797504879; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4FTKOjpjqxbPIrAzsyoMQ1WkgT7f7jUK/8giPjjChIU=;
        b=TTUslYN+/oLLlOWjbaR9H0EsSNb26OauttIEARCaJoG/jtH7PDt9hnCsQ7YnLSAt2G
         pmmzWdknGVDaDKzVLNHlslvuei1OlWBlCoCDfr53ySdbWOq6c6/ejJtLH51VzJ8ssvbW
         K7kO0t0lGwkbHPmJ4leV8JXaVuL0SkgiQx498pR/ITaZAsOXXUd7K5PC3/6QNExtCt9A
         Qem90JW9ASJX/eDf5j0iarHEtyFSTpgxUluFo8P4nxsN3WVUC3jnoZPv+veiLDNX+OhN
         VxGAT91rolJU7qXFXIwd2AzgfIr0D9jU7Ph81/2bnSIO+CSK8TvNDaw5G0Vm5o89gihL
         rYVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796900079; x=1797504879;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4FTKOjpjqxbPIrAzsyoMQ1WkgT7f7jUK/8giPjjChIU=;
        b=XgIwyzbDCtrApGFV8mfQJKx3fnqPGjPu91cC/eNdamf8Z3cK6WYADUo+tNtwNyoiqa
         tJ29dk7G1cXGyvlu/O3mcCXXeuIhLox1f0bvNfRq7DefxgxZ8CahAKd9P4OcSjvj/YAC
         b0YeDKJxJTMK89ffjh5HQilg2gtwmaQymyAbYX9DuiwReKJi6iJtYvYsHEN2MExc3KXB
         Mr40pbRiLYGUdLzu8EKFEcsJkghMcgF73zMyx+ozbXOXLGpfICHlWkPqV0BuWCCIjqxI
         Ld33txlQv6CZyJsNMuIO+QjeExEoKNCdsAaCahO49G4ai28nZN1bKd3HfNOpP4oJmKXY
         KUmQ==
X-Gm-Message-State: APuU4Z9gkWbIg2JoywU4rcphifKAMWH+EMq60tClibSbuk+mUuSWFz/q
	1CMlCWUUO09PNnppAL9kqYUx84cP+r35F9M9LsVP1FVl/EzGninFmtVhIXjnNT/UyFFOb5fD47h
	lI/Rcq4Fu0TB99Isoey4vFNa401tvbt2m6zYtQzRlp63ak/mC6TmnoukA3YwYaGOB/Ygb
X-Gm-Gg: AZFdTZdi0fDHhuV+UlNfIQZGxnp8231ScC9lqZ6r2YBfAGo390Qf4tnJc4ku1gPBoK/
	FUX57ZVEcA7/0OXj6MFjUIjvdpCrv7Cad1oXmrHNtq+fg1oGTTe/8vbILkarYZ3Gtj5DK/SvsCq
	vLA/SdZ2NKM+Vazu7E4XyObnPmsH6PJ3N4/q71NU1aYk1T1AcAd9BUK6vdFbJluWIV1+08uPYzu
	XThkV+dcodYk4IjH61Um5YD3mtCNuzIhWv4eZo4k9OoKgzcjBA2QEXYFty0s/zu2oGYajXvT0Ec
	bi9dBuo1FW93pSxeuFAEgj6UVIo2W5wYvewTXmcoAd4KmmyuOd9ofvb3tlZQuzpnFWm4YxF6im1
	xnvgMi1VUGbZkgroFUsIb0R4ex8Gilx4/fdUCjrflhIUD+mOJdB2wNN7s8A80JFWuVAG8KwLeRj
	Qzer5vEapA
X-Received: by 2002:a05:6a21:8cc4:b0:3f9:357c:bb82 with SMTP id adf61e73a8af0-41c5b5d76abmr5434755637.52.1796900078957;
        Thu, 10 Dec 2026 02:54:38 -0800 (PST)
X-Received: by 2002:a05:6a21:8cc4:b0:3f9:357c:bb82 with SMTP id adf61e73a8af0-41c5b5d76abmr5434736637.52.1796900078542;
        Thu, 10 Dec 2026 02:54:38 -0800 (PST)
Received: from hu-mchunara-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce17474d865sm3334365a12.24.2026.12.10.02.54.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:54:38 -0800 (PST)
From: Monish Chunara <monish.chunara@oss.qualcomm.com>
To: andersson@kernel.org, dmitry.baryshkov@oss.qualcomm.com,
        konradybcio@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, mani@kernel.org, tingwei@codeaurora.org
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, sarthak.garg@oss.qualcomm.com,
        pradeep.pragallapati@oss.qualcomm.com, nitin.rawat@oss.qualcomm.com,
        shiraz.hashim@oss.qualcomm.com, monish.chunara@oss.qualcomm.com,
        ppareek@qti.qualcomm.com
Subject: [PATCH V3 0/3] arm64: dts: qcom: lemans-evk: Update SDHC storage support via overlays
Date: Thu, 10 Dec 2026 16:24:25 +0530
Message-Id: <20261210105428.1539374-1-monish.chunara@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: 4Z4BRFIjAp_hpHhvtKAZXtjYoh22O9R7
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0MyBTYWx0ZWRfXzUd3682SPfQW
 xJEAH5BJvZW+NMGM+mq/bSBZDRxKuD01veAhJXFFLVGLJFjorTN7jvFeVvj4PFWjho/NY9J0r+g
 oqX/Be1EVIihHfpFP+hmTn5x+u+RyqOGtjORhOx2eD6+97lxbdN8kkxnlKwbiuoHnaowQ+6+roq
 5lXVGi5VsN3CUXv/V+TziwpqdWYZAx5tJ47Mqf7uEqPYKYkbNWbiAvlJ6+szJlcAFXHHfIU/nse
 DQfZVfGzPBxNhJWSjwidqVX/ljPPfNj6qbbor5S3VNgB0V7IAZ9hpR+KjX4suIYij8eMZMdKGt5
 jZyserI8nAsvTNz+l3RZA3Ee4YwVkyvJ8KYd2C6knQwM3o06V5a0rITlSvRpBGv+k48aZeiuJER
 xCP+OmjVzpCyy1PX6HdrHxhYK0jb1whoDsosNY2SyR4Yj8eo/AARjAMLx1IBmSmnyX+XLiO8ka9
 RvJ9vToqBROm/4t/c+Q==
X-Proofpoint-ORIG-GUID: 4Z4BRFIjAp_hpHhvtKAZXtjYoh22O9R7
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0MyBTYWx0ZWRfX1Xbcam85UIKM
 ouepjyctRgd5ZeYObHFpmzJ3GE1iMPQqcrvPvFMswkvsV4olBkKBcJOs3JeOp7OSpaS6y48dZrK
 WKEiNb/5PS+ZFZihQ7c313/txg1qEGg=
X-Authority-Analysis: v=2.4 cv=FoiQbGrq c=1 sm=1 tr=0 ts=6b1a84f0 cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=RDglhcVZbWLw3zPQptwA:9 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 clxscore=1015 impostorscore=0 adultscore=0
 malwarescore=0 bulkscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100043

This is the v3 of the series that updates the device tree configuration
for the LeMans EVK board to support dynamic selection between SD card
and eMMC storage.

The LeMans EVK hardware supports either an SD card or eMMC, but the
interfaces are mutually exclusive as they share the same controller and
resources. Previously, SD card support was hardcoded in the main device
tree, preventing easy switching to eMMC.

This series refactors the SDHC configuration by:

1. Moving the existing SD card configuration into a dedicated overlay.
2. Adding the resources missing from the common SDHC node in the SoC
   dtsi (CQE register region and XO clock) required by the eMMC
   configuration.
3. Adding a new overlay to support eMMC.

This allows the bootloader to apply the appropriate overlay based on the
desired storage medium.

Changes in v3:
- Rebase on next-20261209
- Add the SD card and eMMC overlays to dtb-y so that the standalone
  .dtbo files are installed via dtbs_install and can be selected and
  applied by the bootloader at runtime, in line with [1]. Retained
  Konrad's Reviewed-by on patch 1 since the only change is the
  additional Makefile entry
- Reword patch 2 subject to "Add missing SDHC resources" as it adds two
  disjoint resources (CQE register region and XO clock) (Konrad)
- Add Fixes tag to patch 2 (Konrad)
- Use the existing vreg_l8c and vreg_s4a RPMh regulators from the base
  board DT for vmmc/vqmmc, instead of fixed regulators defined under the
  overlay root which are not merged by fdtoverlay (sashiko-bot)
- Use lowercase hex for qcom,dll-config (Konrad, sashiko-bot)
- Drop drive-strength from the input-only sdc1_rclk sleep state
  (sashiko-bot)
- Drop unused header includes and fix indentation in the eMMC overlay
  (sashiko-bot)
- Rework patch 3 commit message, also fixing the typo (Konrad)
- Link to v2: https://lore.kernel.org/all/20261125082055.488583-1-monish.chunara@oss.qualcomm.com/

[1] https://lore.kernel.org/all/20260428123725.3457865-1-vudupa@qti.qualcomm.com/

Changes in v2:
- Propagate Reviewed-by tags (Konrad)
- Segregate the SoC file changes for eMMC command queue feature as a
  separate patch (Konrad)
- Also update the corresponding resources in LeMans Embedded specific
  DT
- Rectify the register address format (Konrad, sashiko-bot)
- Link to v1: https://lore.kernel.org/all/20260826113206.488991-1-monish.chunara@oss.qualcomm.com/

Monish Chunara (3):
  arm64: dts: qcom: lemans-evk: Move SD card support to overlay
  arm64: dts: qcom: lemans: Add missing SDHC resources
  arm64: dts: qcom: lemans-evk: Add SDHCI support for eMMC via overlay

 arch/arm64/boot/dts/qcom/Makefile             |  8 ++++
 arch/arm64/boot/dts/qcom/lemans-embedded.dtsi |  6 ++-
 arch/arm64/boot/dts/qcom/lemans-evk-emmc.dtso | 39 +++++++++++++++++++
 .../boot/dts/qcom/lemans-evk-sd-card.dtso     | 25 ++++++++++++
 arch/arm64/boot/dts/qcom/lemans-evk.dts       | 16 --------
 arch/arm64/boot/dts/qcom/lemans.dtsi          |  4 +-
 6 files changed, 79 insertions(+), 19 deletions(-)
 create mode 100644 arch/arm64/boot/dts/qcom/lemans-evk-emmc.dtso
 create mode 100644 arch/arm64/boot/dts/qcom/lemans-evk-sd-card.dtso

-- 
2.34.1

