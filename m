Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797489447;
	b=pbwRLugvmcNKy51a4WDeV4dKvTKEBTMRa4hviJKrKivJDsxj4au7RGM4GPYaFJq52kBW
	 jZhbxXEKxPh1NVtybgCqpekaRFmmVLKDSJ6xyFMAYY2ayXksNdz+GiIEXveS5x/6yKA3a
	 0D7BHmM1tag8TwW61HaUR1ekLQiPTGGSE5GwLIAkewi2XHvzEYmVWABhuumO6eZUhVuvg
	 eYKi7hPhXssWqTZcB5Gd9KN3PG08ExkrbaJ9ygo1fb9OENNuH/YnXPyerHsqZtip8eMPC
	 IPZTpVBEne+zyk6kc+hA4ruilNO37ZzMl3iutz5wzLM8X5vpjq9Kk454YEp0od2UbIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797489447;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=hHhYekUHKFwhYmVw76DEG8g13JuZN1H1xveuuZtlQk8=;
	b=VRWfxHIR2Iacdx6/CI46+iirVVYOaAWCBYcXUH3A6MeWmivBv8nVUv8CmREfFvQZ/1Mo
	 AfWv3+W+lIkpKnmPAFDGhuLCoznv69ahYLXd+5MOpzJMrDZh7ILwxrUChcOrEBHjINJOr
	 ZajhJ2jacYodTVhFL7lWHa2FLUjbmERGs//rLfMus4SEjWSikkyCAqFu6vd4ZHfenGXfW
	 RoMycAuAaflccjYIpLsPHRxFPkJ0uW2GhVl0vIPFswy38P6qp7mAqO8EbWdqEa5i+gDzA
	 5Q/0HJL9hYRpoN6MEMNkP5faERAAkI6gkSwtvdSiAB5JM8aF4ryKP/0kRU4a0L2b7ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RRM2cfIg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jvD21ykc;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF4FC606A31D
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 06:37:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF4FC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RRM2cfIg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jvD21ykc
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH5VgB71133193
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 06:37:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hHhYekUHKFwhYmVw76DEG8g13JuZN1H1xveuuZtlQk8=; b=RRM2cfIgxRtbP1aA
	WAqeDT6MrZ9Sh5djNHT432qiggDi/jiabKN4rPtw9jw3TOvqaNvM99GssSwHfZdt
	rICq/hqY/JgAX5FqBU20fsaQO/ftkAa4/sb8RdQwrwgxY9IGJSdRccQHZI+4X35S
	qeegGVzjJDvmqcoSHNzN+YD5XsANz7KEVJCDofOJhaSJfo7C2GYi8XKlo9HJZ580
	LvUYJzgk17jYyc4F2j4xG39XsoPZgPaLt6meNULmu1PFvP3wbfclMVBPqtLcdSN1
	c1TTYKLbhx2daWXM4d2VM9k8UZTK0nLK8aHnMZNFECtt/CqHsiw0J6A6QFFgaak6
	SOiy7w==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm9nxr7xs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 06:37:25 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f55507df43so871045ad.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 22:37:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797489445; x=1798094245; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hHhYekUHKFwhYmVw76DEG8g13JuZN1H1xveuuZtlQk8=;
        b=jvD21ykcCs9j5HNz/NftqcFqbRKMv0fXEHPDL6WTlmOGenBXqvl7xFtEqPMJOzBEif
         gRFF/DFPMhS3FYKYQogCLAUMJ2ShecIJEFOvZvfk5OHU2xTAyGOz22DpWmyE4GdYiY0R
         kbz5NSG7JMxEiazuCRMt6NSX1PYcRhRzcY9lL/Zrh9D5gnEAJlqiepixZj/jboon1zyq
         VFNvRcqL+mdU7RDU+/94+CNoEZAxC5elof7p/lXib37yi2Rb41xnrH2ha/1HPhjlk3BO
         6sRX0BM2hiUVEiaza+R5idLHe44Dy8SdA2fdVuqXjLJpl2cKOJmK6rzlb2BDztZ3YU7i
         SM5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797489445; x=1798094245;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hHhYekUHKFwhYmVw76DEG8g13JuZN1H1xveuuZtlQk8=;
        b=yJXsw/5Ridy7GJvS1Da3qBkoa9dp7KPorql42uMIMyzhPhS1WIvn60hEn8ITG5dXS1
         TVrp8ilB+zxBlW+swSpsVkSG+Vbzn+Jx4JIVgnHvJX47XRbSn4rfNXCIdftdCKzfEXF0
         d0DxXnrMRniIHGNWEgh2Lf17YcdIufPHs4p9oeIFZIb7ap4jLE1Odn7ZgQEMieoR0cE+
         sn4TOW6MFxFZPHFcS5/j4c1uF+VhKGKcL91dvE79bM/LeBegVmbffa6y9VsB4WYxBUYb
         2y+lL90E1sfZO9u+CuKTTGgc5hIDzFdIp0CGJdBrj+7fmTS/nwatbyXsiH+mNLhEHsTG
         yNSg==
X-Gm-Message-State: AB4q+uG52viX7Fm6VxAxNuE0nOJSMyMgvZTctiNWS212sAe1tTQ0opAL
	DPH1zAz3jloCT4+SAnwmwzGBzwqAQa4B/B9+ZKFQQJ5zy0sK8NWeDPOOXG9DQBDowG2Lu4WLOV4
	ye/mlDV3g8BDqQiwOABVM3aWlDSLl+KMnPz8Om+X/jiJdc7/TnznKII56o1ED/JWqSztr9g0V4T
	aZ
X-Gm-Gg: AZFdTZe860rkjfcZy4WeTTNleJTgqU7zb/g19GLzw3B+Dl365+jgthBKU2tEnQC0JMO
	JwfawEa9NMeoqbD11KLZVLqszzr2BHk16/jZ37181TLdIzTzyYE8NUV/SvSkNWIn1zvBxcVmIfP
	PiZxzHsvizPj7ShCQ3V52ekdzAMU6cCoErgTPajxO+lPT9ls20u/2E50N7VzQhzasGBcddNSiNI
	XlV2g6L/0J8yqtdUuikewedNIJYow6LzbzB9zLh+Bv68XB7dx0W++bexlLmtY9oZRW6yHwp0+iV
	wlsAaf5x/LalQWUaP6oo5n8mdzosscYm+9yYk4MlK9jzKaVA/pYf98yqzWVCyK3gQ8JfPaCa1Ig
	DZTTAaURRj1V3Iti7GdkpBPgM5bMNE3FQUoH5cZCED1WOEiXCm9VFfGz3tm8g2LsVYk6uzHouQq
	KDXNSlILGdesQ=
X-Received: by 2002:a17:902:e884:b0:2f1:9311:2da5 with SMTP id d9443c01a7336-2f548c676femr9852605ad.45.1797489444756;
        Wed, 16 Dec 2026 22:37:24 -0800 (PST)
X-Received: by 2002:a17:902:e884:b0:2f1:9311:2da5 with SMTP id d9443c01a7336-2f548c676femr9852435ad.45.1797489444227;
        Wed, 16 Dec 2026 22:37:24 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a28b30sm65771695ad.13.2026.12.16.22.37.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 22:37:23 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 12:06:25 +0530
Subject: [PATCH v8 09/10] phy: qualcomm: qmp-combo: Add per-link-rate
 auxless/LFPS and drive level for Glymur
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
Message-Id: <20261217-glymur-phy-v3-v8-9-404b959b4d03@oss.qualcomm.com>
References: <20261217-glymur-phy-v3-v8-0-404b959b4d03@oss.qualcomm.com>
In-Reply-To: <20261217-glymur-phy-v3-v8-0-404b959b4d03@oss.qualcomm.com>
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
        Jeff Roach <jeff.roach0@gmail.com>, Luke Macken <luke@phorex.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797489389; l=6542;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=x/ezRJIMPyMKdklkw23u5uKkC8hX8fz+74X9xMym9dE=;
 b=WgYMZ2hck31nBjbr+dpTLYxDnbmRaQ1Jmv2RhfNKaM/mqLW+ITDgFmF3Zr/XPNYjV5K7O5toT
 rtqOQYBfaUyByw9GC9I/u2hoorwXxH7OMzs2QuDU9i8jaGvxwMNJWAp
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Authority-Analysis: v=2.4 cv=fO2sTpae c=1 sm=1 tr=0 ts=6b238325 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=mO8_gwkcAAAA:8 a=H8RBPz8ouLndZUhEoksA:9
 a=QEXdDO2ut3YA:10 a=GvdueXVYPmCkWapjIL-Q:22 a=InTEqNb8lIr1xazlwGwc:22
X-Proofpoint-ORIG-GUID: NkwB8hOjnL5A8hTNbne39hmwf6Vv3cAV
X-Proofpoint-GUID: NkwB8hOjnL5A8hTNbne39hmwf6Vv3cAV
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAyNiBTYWx0ZWRfX6TmU7hSdMQRG
 ncrvj+yfpQD98qxSUxZN7oq2N+M+ihJmRGRkPNxDOulQ4KgVOAa/lzxjlL2mIypNEJDoaIa3BfU
 9cH+kRWErZa2a1+/JuMyeY3E785c+gvMaATD77bWeaQtQhVsg+lvKOnDHo6/9GLJg2QXzMEWUx2
 xHvM66BIWlWA0tYzT7ZtGn5aa5dlS4rJMmjYszhyzVKgfxTB4gj8GvenxP9zh1voMWvL/DTHjMC
 n+IgvRA1ws8/iauEcHwbrCYe7twniASHT+N07OYfFErfaifqft95zapNnnUFOsoZYk+E6VIIV5K
 5f5EJU17Jy7448L1uYt4AKo1i6KIHGD/3SHMU+wH43+3Pq7WKXlpIW5v7/KsbROwc5yoJDE/QMS
 64PHXQvWfDitwacugnQIbajHc0QwkHvD3Qr2l6r/QX+t+XqMKesBE+nLYvpaKX43MNIP7TN+mHQ
 s9DFIr7nK9fDxYExFMQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAyNiBTYWx0ZWRfX2hH84t8XL997
 ImrCrush1wcQ1syj+qQIjKPppTIvyuF5O6iS3tH6AIpq0PhvQNWUqlI2GaAXByUBMMtmrIcCjZK
 F8X+yEpmVRS2XFOnBSGtihjWT+ENKHk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 suspectscore=0 clxscore=1015
 phishscore=0 bulkscore=0 malwarescore=0 spamscore=0 adultscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170026

From: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>

Add per-link-rate auxless setup/silence and LFPS period values instead
of fixed HBR constants, so RBR/HBR2/HBR3 get correct signaling timing.

Add qmp_v8_dp_drv_lvl() to look up LN0/LN1 drive level from the swing
table and validate against the 0xFF sentinel. Without the check, an
out-of-range v_level/p_level combination silently masks 0xFF to 0x1f
and writes a garbage value to hardware.

Add qmp_v8_configure_dp_tx() as the Glymur .configure_dp_tx callback.
It writes a default TX_EMP_POST1_LVL before calling
qmp_combo_configure_dp_swing() for per-lane TX swing and pre-emphasis,
then writes LN0/1_DRV_LVL via qmp_v8_dp_drv_lvl(). Previously
glymur_usb3dpphy_cfg used qmp_v4_configure_dp_tx() directly, so
LN0/1_DRV_LVL were only written once at phy_power_on() with the
initial [0][0] swing values and never updated during link training,
causing link failures at non-zero voltage/pre-emphasis levels.

Fixes: d10736db98d25 ("phy: qualcomm: qmp-combo: Add DP offsets and settings for Glymur platforms")
Signed-off-by: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>
Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Tested-by: Jeff Roach <jeff.roach0@gmail.com> # HP OmniBook X 16 (Mahua)
Tested-by: Luke Macken <luke@phorex.org>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-qmp-combo.c | 81 ++++++++++++++++++++++++++++---
 1 file changed, 74 insertions(+), 7 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
index f7473765f016..2c5c94a1b54c 100644
--- a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
+++ b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
@@ -2697,6 +2697,7 @@ static int qmp_v4_configure_dp_phy(struct qmp_combo *qmp);
 static void qmp_v8_dp_aux_init(struct qmp_combo *qmp);
 static int qmp_v8_configure_dp_clocks(struct qmp_combo *qmp);
 static int qmp_v8_configure_dp_phy(struct qmp_combo *qmp);
+static void qmp_v8_configure_dp_tx(struct qmp_combo *qmp);
 
 /* list of clocks required by phy */
 static const char * const qmp_combo_phy_clk_l[] = {
@@ -3472,7 +3473,7 @@ static const struct qmp_phy_cfg glymur_usb3dpphy_cfg = {
 	.pre_emphasis_hbr3_hbr2	= &qmp_dp_v5_pre_emphasis_hbr3_hbr2,
 
 	.dp_aux_init		= qmp_v8_dp_aux_init,
-	.configure_dp_tx	= qmp_v4_configure_dp_tx,
+	.configure_dp_tx	= qmp_v8_configure_dp_tx,
 	.configure_dp_clocks	= qmp_v8_configure_dp_clocks,
 	.configure_dp_phy	= qmp_v8_configure_dp_phy,
 	.dp_aux_cfg2		= QSERDES_DP_PHY_AUX_CFG2_V8,
@@ -3926,23 +3927,90 @@ static void qmp_v4_configure_dp_tx(struct qmp_combo *qmp)
 	qmp_combo_configure_dp_swing(qmp);
 }
 
+static int qmp_v8_dp_drv_lvl(struct qmp_combo *qmp, u8 *lvl)
+{
+	const struct phy_configure_opts_dp *dp_opts = &qmp->dp_opts;
+	const struct qmp_phy_cfg *cfg = qmp->cfg;
+	unsigned int v_level = 0, p_level = 0;
+	u8 ln_drv_lvl;
+	int i;
+
+	for (i = 0; i < dp_opts->lanes; i++) {
+		v_level = max(v_level, dp_opts->voltage[i]);
+		p_level = max(p_level, dp_opts->pre[i]);
+	}
+
+	if (dp_opts->link_rate <= 2700)
+		ln_drv_lvl = (*cfg->swing_hbr_rbr)[v_level][p_level];
+	else
+		ln_drv_lvl = (*cfg->swing_hbr3_hbr2)[v_level][p_level];
+
+	if (ln_drv_lvl == 0xFF)
+		return -EINVAL;
+
+	*lvl = ln_drv_lvl & DP_PHY_TXn_TX_DRV_LVL_MASK;
+	return 0;
+}
+
+static void qmp_v8_configure_dp_tx(struct qmp_combo *qmp)
+{
+	const struct qmp_phy_cfg *cfg = qmp->cfg;
+	u8 ln_drv_lvl;
+
+	if (qmp_v8_dp_drv_lvl(qmp, &ln_drv_lvl))
+		return;
+
+	/* Program default values before writing proper values */
+	writel(ln_drv_lvl | DP_PHY_TXn_TX_DRV_LVL_MUX_EN,
+	       qmp->dp_tx + cfg->regs[QPHY_TX_TX_DRV_LVL]);
+	writel(ln_drv_lvl | DP_PHY_TXn_TX_DRV_LVL_MUX_EN,
+	       qmp->dp_tx2 + cfg->regs[QPHY_TX_TX_DRV_LVL]);
+
+	writel(0x2b, qmp->dp_tx + cfg->regs[QPHY_TX_TX_EMP_POST1_LVL]);
+	writel(0x2b, qmp->dp_tx2 + cfg->regs[QPHY_TX_TX_EMP_POST1_LVL]);
+
+	qmp_combo_configure_dp_swing(qmp);
+
+	writel(ln_drv_lvl, qmp->dp_dp_phy + QSERDES_V8_DP_PHY_LN0_DRV_LVL);
+	writel(ln_drv_lvl, qmp->dp_dp_phy + QSERDES_V8_DP_PHY_LN1_DRV_LVL);
+}
+
 static int qmp_v8_configure_dp_clocks(struct qmp_combo *qmp)
 {
 	const struct phy_configure_opts_dp *dp_opts = &qmp->dp_opts;
 	unsigned long pixel_freq;
+	u32 auxless_setup, auxless_silence, lfps_period;
+	u8 ln_drv_lvl;
+	int ret;
+
+	ret = qmp_v8_dp_drv_lvl(qmp, &ln_drv_lvl);
+	if (ret)
+		return ret;
 
 	switch (dp_opts->link_rate) {
 	case 1620:
 		pixel_freq = 1620000000UL / 2;
+		auxless_setup = 0x03;
+		auxless_silence = 0x06;
+		lfps_period = 0x00;
 		break;
 	case 2700:
 		pixel_freq = 2700000000UL / 2;
+		auxless_setup = 0x04;
+		auxless_silence = 0x08;
+		lfps_period = 0x11;
 		break;
 	case 5400:
 		pixel_freq = 5400000000UL / 4;
+		auxless_setup = 0x09;
+		auxless_silence = 0x11;
+		lfps_period = 0x33;
 		break;
 	case 8100:
 		pixel_freq = 8100000000UL / 6;
+		auxless_setup = 0x0f;
+		auxless_silence = 0x1a;
+		lfps_period = 0x55;
 		break;
 	default:
 		/* Other link rates aren't supported */
@@ -3952,18 +4020,17 @@ static int qmp_v8_configure_dp_clocks(struct qmp_combo *qmp)
 	/* disable core reset tsync */
 	writel(0x09, qmp->dp_dp_phy + QSERDES_DP_PHY_CFG);
 
-	writel(0x04, qmp->dp_dp_phy + QSERDES_V8_DP_PHY_AUXLESS_SETUP_CYC);
-	writel(0x08, qmp->dp_dp_phy + QSERDES_V8_DP_PHY_AUXLESS_SILENCE_CYC);
+	writel(auxless_setup, qmp->dp_dp_phy + QSERDES_V8_DP_PHY_AUXLESS_SETUP_CYC);
+	writel(auxless_silence, qmp->dp_dp_phy + QSERDES_V8_DP_PHY_AUXLESS_SILENCE_CYC);
 	writel(0x08, qmp->dp_dp_phy + QSERDES_V8_DP_PHY_LFPS_CYC);
-	writel(0x11, qmp->dp_dp_phy + QSERDES_V8_DP_PHY_LFPS_PERIOD);
+	writel(lfps_period, qmp->dp_dp_phy + QSERDES_V8_DP_PHY_LFPS_PERIOD);
 
 	writel(0x3e, qmp->dp_dp_phy + QSERDES_V8_DP_PHY_TSYNC_OVRD);
 	writel(0x05, qmp->dp_dp_phy + QSERDES_V8_DP_PHY_TX2_TX3_LANE_CTL);
 	writel(0x05, qmp->dp_dp_phy + QSERDES_V8_DP_PHY_TX0_TX1_LANE_CTL);
 	writel(0x01, qmp->dp_dp_phy + QSERDES_V8_DP_PHY_AUXLESS_CFG1);
-	writel(0x11, qmp->dp_dp_phy + QSERDES_V8_DP_PHY_LFPS_PERIOD);
-	writel(0x1f, qmp->dp_dp_phy + QSERDES_V8_DP_PHY_LN0_DRV_LVL);
-	writel(0x1f, qmp->dp_dp_phy + QSERDES_V8_DP_PHY_LN1_DRV_LVL);
+	writel(ln_drv_lvl, qmp->dp_dp_phy + QSERDES_V8_DP_PHY_LN0_DRV_LVL);
+	writel(ln_drv_lvl, qmp->dp_dp_phy + QSERDES_V8_DP_PHY_LN1_DRV_LVL);
 
 	clk_set_rate(qmp->dp_link_hw.clk, dp_opts->link_rate * 100000);
 	clk_set_rate(qmp->dp_pixel_hw.clk, pixel_freq);

-- 
2.34.1

