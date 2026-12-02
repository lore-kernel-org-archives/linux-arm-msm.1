Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206137;
	b=rlmiKTeLTdqfRVlhHpYKb95DwY4s9T9Zctt9nH6vouviGhJX4CPo9TdRMMu7vlI7gUC6
	 4ww7WqwE6oLU81VBTqOinif8W2iiaEND3ScyhEZ4WKec3Oemz5ofppMTIsaE+EuWizGDZ
	 Z+yZ5bkqadnxY+8zBindND27nEsSFxf5zi8ChOec5iKRFhKutgCI2sNuThnrglFIuJW7V
	 meJJT+YsuP9RUbGB0ZxwFNOyKDqeoPXZcJT8eNwaQMRzzKq6HwF5Dxp24XlET9D/bntVJ
	 LbCIznqJT7vChHjRma6lmS7dIvBTrlnWtS6SUSpsli1MG9+4Lvp0PWpZ/fio3Oi5xKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206137;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=gBqHGtrG7Y6A662EzfbTcxcCZjXDExxirgzyZVy/QuQ=;
	b=AA+poLhyo4EiHNwVEeUZMLqZLGEXYWARJGiJsqrnW4mIEDJQj95QSgWMHkxjYXx9FPS+
	 SEdDUbGEctzkSvNEThdthiG9dtfn6v09odi4yK2IYts6DYBOd3XBHmm4QPxG4EBRiLIaF
	 LFlImFZpo9vf50e9Z3FTQ++MxIvrhWXXPQD/u1mvTNo6QDfAX/USOpjyJW4mF1j3omqnD
	 0ruizax0+7bn2+/yyjM/ZOxPhkKc3OTh2K4V+R2xyPuhCn9Fx70lOCsQzDVdlQFY6VX3j
	 pALSwGLxVQYlL5k/3IGXyY+CQYYpanwucvFgPu2t0eReiFFjVtAci6fShOX1YxSjfnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HnxHTh1a;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hmAfle+3;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E22D1606A6B6
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 10:08:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E22D1606A6B6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HnxHTh1a;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hmAfle+3
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p7HK2382959
	for <linux-arm-msm@vger.kernel.org>; Wed, 2 Dec 2026 10:08:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=gBqHGtrG7Y6
	A662EzfbTcxcCZjXDExxirgzyZVy/QuQ=; b=HnxHTh1amRQ2st29Mn6LwisbXuv
	Jfjr4rFSIJu46MUGlqzJ6ilGEXsvbGmRK4DvqUhclAHql9Gd6XyK8VN7tnoBLYpd
	CVQ1kGMjfhD3BhY2O7i7nMAQSfsxj7y8JUokW1zy6BFDmrmq6EhlXaaO2zvIq92M
	wU4OH2qLFmg1036Ffzs8Mm9OemiOsWFiwXP+THmpGO0rQKPsplO8TQYAD19NCyKu
	GtyC0m7LhYDq2nVrJV2OE/bEgt8ydyQ30dXzCLOOJfOY9lpE1vxOx0nPGAZeWVwg
	BYKlOPJhbBl9L0kxzz4yYoeiOSgFSAkEjH1O+cvx/zbFHJQ5mtv/sc3dc+Q==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja5p9jsgp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 10:08:56 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f045e399acso117513535ad.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 02:08:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796206135; x=1796810935; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gBqHGtrG7Y6A662EzfbTcxcCZjXDExxirgzyZVy/QuQ=;
        b=hmAfle+3+rhngPMzvHquxYokEjGaRkEJ5yZWfFIqw4uByPtYNFjEVr0PD3V7auX9u/
         yWUViNBU9dcCdKCQ0s/Ho6Jzql42hIJQOJNYmbzXFHrU7NWJaQUdTH35RIBWf9uG0X+3
         h+NhXi7auBHXi6G5fjcKwADHuW0fFrYmUy9qPTYifD6VnlSNswpN2pA3dVTLIOtzDjew
         PeahCOqBRusHCGl3lz8/gijWTBHDFu6/2h5gpFAZFSlzAskY8WQTeRrD0FFTAyo/rau+
         r7l0+bGHRcQQKUkiZatwWg2bpbOJOzFE5LmI2E9RF+TvuLW8rlijcNaeMJWw3LqUMAlg
         mCZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206135; x=1796810935;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gBqHGtrG7Y6A662EzfbTcxcCZjXDExxirgzyZVy/QuQ=;
        b=TheYQA5V5XfvWwaZlfYmLEc46qr6zVTOEC22+lKqTWkBCuJKPF1JAVIXom+GrPPBlK
         bu+H5e9ndB7m2Nc08abTWeGjbglsYMmF3rlU5ksM9kGkGs+DOSLHFa44dkAJ72UKWiMZ
         UqWqM2rN9EdXlMR12zYMoFhJCrs6Dlnq+4snt91UZlEjhGlYT/Mi3OXffvnabrn+ByJR
         /ooCYI+ztvywjFCQvWoi/MMgoZblERI0aDFQwSoOBSapNP/pfVxzyz1/D/Rqr0i6SmVp
         v9QSI06mXt5Jzyjloc8napeUZoo9FaLed4e3UfG5SIH+LAa5nN6W/pilwU7ElF5tNqmj
         Iofw==
X-Forwarded-Encrypted: i=1; AL+hErEgr7pAieovyAnElJ4GlxfCV8too24aNfZ38P6r9hv0FWY4gfcduUddyVhRF1C0yAoXxaz5eJ5RDxvmD/4t@vger.kernel.org
X-Gm-Message-State: APuU4Z98odngnLC4oJgB0IjkZmvfX4TDeXfyVXB6H3afEPlvNTr3Bv4Q
	ooef/XguiO/C55UTuReJgbfJyFqE6TTtiD4NdxY/NCE3OLvgJ8VGeGFVynyjcIHdAEbr0eMJI8q
	ut0oHvNgCiDVy8KVpXs9O4UaG57YgM/ob++KJhqrgoSb72q+XnU6+fba/OwkzKM2ZS7+Z
X-Gm-Gg: AZFdTZd0eNBAJoPAKi/Sdn2+2vtfDn0v45CtEYZaUWW3ECKkOrKBx5HTDDrrSZe+wMQ
	fNXQgtDzVMPlemQDT2Fpq0c7M9qY7odFc1nX2cj1NquKO5toy880xAJdEi7fMJozkKPRxw5ZpNM
	t7Aj2K1740j+08YyumQ7logO7DhBpByMJIRAUmBulBKNyPVqLM1nrWvAdNvMuMYjHAXo5+Ly07Q
	7UXPwcQbQPl1OWMR/WiFOjeHJybytVeeCPnWUKg1y7uTtuuqFXjEg2hv/PddCj7R2Hd/iMs9EhJ
	YOI+u20ttRCmjrousFsSEQwl+a27hurnr+3PAS62Ge5WnIXj+xYQZeP1m/dYYFkOzcwepS/iDCj
	XqMIErQvnWEeWO/fv4XaM3QV/HfxibE0OilDBQqVH/NZVR6NfazcDYn8vb/Xz0wOmBDCV3VIeVY
	cekQ==
X-Received: by 2002:a17:902:ef4c:b0:2d9:4358:73ab with SMTP id d9443c01a7336-2f03f1cfb63mr409418585ad.19.1796206135449;
        Wed, 02 Dec 2026 02:08:55 -0800 (PST)
X-Received: by 2002:a17:902:ef4c:b0:2d9:4358:73ab with SMTP id d9443c01a7336-2f03f1cfb63mr409418345ad.19.1796206135015;
        Wed, 02 Dec 2026 02:08:55 -0800 (PST)
Received: from hu-prashk-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03ee844acsm204391955ad.2.2026.12.02.02.08.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:08:54 -0800 (PST)
From: Prashanth K <prashanth.k@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Kishon Vijay Abraham I <kishon@kernel.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Manivannan Sadhasivam <mani@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-phy@lists.infradead.org, linux-kernel@vger.kernel.org,
        Prashanth K <prashanth.k@oss.qualcomm.com>
Subject: [PATCH v3 2/2] phy: qcom: qmp-combo: Add PM suspend/resume callbacks
Date: Wed,  2 Dec 2026 15:38:15 +0530
Message-Id: <20261202100815.3144017-3-prashanth.k@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202100815.3144017-1-prashanth.k@oss.qualcomm.com>
References: <20261202100815.3144017-1-prashanth.k@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=Ft6QbGrq c=1 sm=1 tr=0 ts=6b0fee38 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=OhzqtntE-aYjV8cgDogA:9 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0MCBTYWx0ZWRfX16KpuiwdA+AL
 hOYefHk+MzuB895q21gegUCcuRWgw73RCXUdwEhMJ9nHc7s9HTScGuiKFi1x/6bbUkl7skFCHyc
 JnsvT0miraBaIEyrSF4lsEDKBZ1BskI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0MCBTYWx0ZWRfX2d1omwJhhbOv
 3/f1laf8xM2QYCJLlsnj95kmRHnOnvD3puxB/0YKmTHexfZGmI0NSXKvpdehCPbl6yL2lo1nCqp
 ED8Uxq/Zf+A++8+VFtqzBlKp8a9H4Bnxql1zq+i1Pb0+0mO89uFq8eZmvpBT1Y6jGOJMwcAvI6G
 VAQ5EiU/VW5RLKKlIOO1St5n3+IhZWVN4OiBxKw0BCSuNhqb4qNFwG3tatsIGChtYmeLIct8dFC
 y9tlMBVGkexW/MZPLVaNyr8Lyt8pv3i/p5PZqwYgquZvyuDxkaBs2sViaPyoaHEyZ8lVWB6nEL6
 fvmx7MPor3h5BcGapWs7QnrBlyp0DS6kAaMxvXDqYBiMuZ0empB9XB859cNFajjkXkcWmLZ0w00
 m0gdQP3+JwH0S5rGGcCJMZ2YJTar0Jw+N5lQio2mkfXGt/2xHDZyLca3LWFcHJ/4vq15THlcCY+
 XzOXpubYnLvPWHgwwJw==
X-Proofpoint-ORIG-GUID: 9O7zbW4K8KJXO4_altRVkbdV68OT2D2x
X-Proofpoint-GUID: 9O7zbW4K8KJXO4_altRVkbdV68OT2D2x
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 malwarescore=0 adultscore=0 suspectscore=0
 priorityscore=1501 lowpriorityscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020040

Currently when we perform system suspend, the phy clocks aren't
turned off leading to power leakage. Prevent this by adding PM
suspend/resume callbacks for the qmp-combo-phy which toggles
clocks on/off correspondingly.

While at it, add mutex guard in runtime_suspend/resume in order
to prevent any race between RT operations and phy_init/exit(),
as it can lead to unclocked register access crash, underflowing
the clock enable counts.

Signed-off-by: Prashanth K <prashanth.k@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-qmp-combo.c | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
index 61d8b7a5ce8f..8e5dfdd55c3c 100644
--- a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
+++ b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
@@ -4717,6 +4717,8 @@ static int __maybe_unused qmp_combo_runtime_suspend(struct device *dev)
 
 	dev_vdbg(dev, "Suspending QMP phy, mode:%d\n", qmp->phy_mode);
 
+	guard(mutex)(&qmp->phy_mutex);
+
 	if (!qmp->init_count) {
 		dev_vdbg(dev, "PHY not initialized, bailing out\n");
 		return 0;
@@ -4737,6 +4739,8 @@ static int __maybe_unused qmp_combo_runtime_resume(struct device *dev)
 
 	dev_vdbg(dev, "Resuming QMP phy, mode:%d\n", qmp->phy_mode);
 
+	guard(mutex)(&qmp->phy_mutex);
+
 	if (!qmp->init_count) {
 		dev_vdbg(dev, "PHY not initialized, bailing out\n");
 		return 0;
@@ -4758,10 +4762,9 @@ static int __maybe_unused qmp_combo_runtime_resume(struct device *dev)
 	return 0;
 }
 
-static const struct dev_pm_ops qmp_combo_pm_ops = {
-	SET_RUNTIME_PM_OPS(qmp_combo_runtime_suspend,
-			   qmp_combo_runtime_resume, NULL)
-};
+static DEFINE_RUNTIME_DEV_PM_OPS(qmp_combo_pm_ops,
+				 qmp_combo_runtime_suspend,
+				 qmp_combo_runtime_resume, NULL);
 
 static int qmp_combo_reset_init(struct qmp_combo *qmp)
 {
@@ -5748,7 +5751,7 @@ static struct platform_driver qmp_combo_driver = {
 	.probe		= qmp_combo_probe,
 	.driver = {
 		.name	= "qcom-qmp-combo-phy",
-		.pm	= &qmp_combo_pm_ops,
+		.pm	= pm_ptr(&qmp_combo_pm_ops),
 		.of_match_table = qmp_combo_of_match_table,
 	},
 };
-- 
2.34.1

