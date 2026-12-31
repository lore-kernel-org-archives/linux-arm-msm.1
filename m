Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798719190;
	b=gOdiRFCiH0N1qG+tUFXy+GDOUpfT8BWe17KP2Xi6oKNFiMy2mwEkBtpAL1QPbdmrKPQq
	 keYzab6fw6Wg1ZirPpo+xiIM0kPW743MiIkPv2eLwB70Ut4z34JozYCdEYKhJAUrhOmv3
	 F2eVSoJ9Sw5rq/Z70kgGo/A/pSpVi1nPfokl8XkEKxa3waQk7FCQuNPc4IRNZJveFo98v
	 0uripVPbGQQ1GIaVXW+UKOMVKlKiIfljI7K4YqpogLSdhZMDsoQ9wze5Ipy5zhjS+l5eo
	 BM4JAxtLY4CqgKe9BQFe92NTW1zMDs2LtBRXmBH09ugb/0itT3hvZK3n8jqV2yQEz9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798719190;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=7CcZNWUyJ0JFmWY8ikUyjQDdHzPjXeMFpxg8Ex9OFzs=;
	b=tWmFec4Is+UKfqWFw+QRC+0v5DT8G+UFmK4cDERUw/TogVq9xLixp947vgcN5bDgYHJj
	 a+yHHcloMRCs5QG3zhKWD6Y2Jac8a4HV8HUjIz42Am/bYKJZH9sCw37Ez5GPx7lVT9D92
	 OK69qBfYc1o5OCiG+JTIUAvnpKro+i1lHgIs9SWAdftkUfjy8IQpKy1sOKntmACnNJfxG
	 UPWmKzhTKbj06+9DBSVRmhbtHwGYTM80pkv5pnKKTta7Pdh3QOnztZrkOejWldllHoQ4i
	 5iPKXTxVsZKihzvuGutyNOXirGLPmtwnZ1YiBXipVywBWO6TNAkoyinqZPIWLnA/9lQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="M/11HQtC";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J225pZ0Y;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 755DA606A683
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 12:13:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 755DA606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=M/11HQtC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J225pZ0Y
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BVAtDFn2915736
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 12:13:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=7CcZNWUyJ0JFmWY8ikUyjQ
	DdHzPjXeMFpxg8Ex9OFzs=; b=M/11HQtCaJP9/7Pbz7BhTclk2lSLkllpMTpUbJ
	tfaCO/9xxlDxEAUdvYRDl5I2otlftvP567VIAd5HKlTcDdtpoyExlvIEJyNNFP3M
	6lIfLpGc52baVPYAX4+8kNqcm33b+d+xnCcN45rgSz/IVB7GLSLpoIUP/6vgh/s5
	aUKeVrKbo20G3+XrScby9d2xvtqIVl9d1bWeoUGkjPzRHble92y96LMC6MBxOp7a
	uClpAQnozw9SaOkovIfA2qeYc/jK/i81NguLJePueF8ecav+JSZxe6MpaJVPjVqH
	icxtjBrYJ2QvuUJrwNN04vLkXvJethYx11mXdXVmS3RSv8jw==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jw3m6tsuy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 12:13:08 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b933ce3f96so6709238a91.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 04:13:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798719188; x=1799323988; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=7CcZNWUyJ0JFmWY8ikUyjQDdHzPjXeMFpxg8Ex9OFzs=;
        b=J225pZ0Y3JLfes/UDK8qMZrLOiERc1dv457Af1zItgRMFrs6icLhBoeG0wNiKhxPxf
         FO080LXIM4gpDmbKjj1FHdKN3LWU1hPjynuZoLA3uoK9cXbkpZYsjp480XtxJB4JbgE6
         hMlOmQilxAThCXe154KwRDWN0MDCE/8H0ZpT/RN/mVtXIIzbIaaF6c90BDDDcvIsfVeS
         fhGkBKmAQa/dqG/nMB84W+89SYogNktL655hlMNi3gHLjEVc9r1YKX6B8oz/V+gm9gHl
         BBoSmPUdc3xXKm4fJWJGZpTDFkosc31eKuVG8NKlH5rHUr8+tf6b8Qo5u9mwuXVDOUGC
         VNiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798719188; x=1799323988;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=7CcZNWUyJ0JFmWY8ikUyjQDdHzPjXeMFpxg8Ex9OFzs=;
        b=1S0DPlU9k6IN69wLnlga1Ke9U64lvc3tPq1VIHxyEXU9uHf6mAzWm18HXnV29LHDN/
         VBDYLcqMrBmxPOrC13SFM6lL6ymElBEtXqhea6pnqCtF9GWxVy0J05tNZnXOfw5d6TGe
         iVKWFaDXbSyx2emGCHU34/+Rt2BXgPPYHpctIQzg8d9xqlFhwLN0jRyPrahUPdOPR47L
         sVe+GJRoCfAM5AlHJw5j4x2rHCKdOhg4kDruXhO8UfUy0Q55wczGdgqMrgiAkSqauoqZ
         D/rjwfqf3OTjPjVJUF561yu2lJfkF9tXcOOJP6t0K5q3KWh5puwHTPQPzo8zx6pKNLnA
         5dtg==
X-Gm-Message-State: AB4q+uG1gorB1QGA48TJIwliAC1yNJgzpfhvsVkUT28y6DP0E9J0Pd8K
	T8o7amotZb05kPsrzyR5UNyjB/TsNCQmY4jkuSqahvYixbXF1ESWXx4SkO03R9Uj8qqelI8xgMb
	XK8Cum+8SKTjfFRz5xJKav+mZLOaaACKNowqD1v4pad1RfDDr5cpr1ekqNVcsobNq6ofb
X-Gm-Gg: AZFdTZc/25eBGbPI5w67AjT9xCpqyiewGRMtv+RitZJTCgcKPzn4ha+xGEAZpPQNX+q
	43JzWZ6KXcPeJbLlo2LrgJeFP9NoEDMXg93ZNRMRba/mHnqSBvLAGdZRhzsUonE1NFTQrRLDY4m
	Iy+x0gy7Q8J9YobkodmFJRYspbb+9jenHnipRhYJ+qNDlkLadVfw3NFaSF0qObf/b7I8Oi19cbU
	PrmPExtsrHs+mMfCsPAivFUVx7vXCJoGqgbolAUBsirzZOQKmx2ohjStfbdRXMUmUAPcR2EnEYc
	FJAgQMo5dnOcA1WuMrD/zpnSaruSk/NNYLO6v2Z2NDKREImNO6EHcGeVtJgThaFITuavKvtyjbr
	RunWbaS1y+iTdUWZqU+9Yi0P1162vo15JVYG80Cor2WliaNdb18cYRMgoIGrckC6yDQntk3cs1w
	p24diBL2ZMAXPOQgx0hkmM3UvWavxSvDohTdTt1DBoNStpnZshUGa4bGUMiCsUfal4/z+WKvBmz
	Fq3kCw=
X-Received: by 2002:a17:90b:268d:b0:3bb:d231:5476 with SMTP id 98e67ed59e1d1-3bbd23155d9mr21989514a91.35.1798719187799;
        Thu, 31 Dec 2026 04:13:07 -0800 (PST)
X-Received: by 2002:a17:90b:268d:b0:3bb:d231:5476 with SMTP id 98e67ed59e1d1-3bbd23155d9mr21989489a91.35.1798719187276;
        Thu, 31 Dec 2026 04:13:07 -0800 (PST)
Received: from hu-pankpati-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc95d30c93sm21356063a91.12.2026.12.31.04.13.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 04:13:06 -0800 (PST)
From: Pankaj Patil <pankaj.patil@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 17:42:54 +0530
Subject: [PATCH] clk: qcom: gdsc: deassert SW_COLLAPSE for collapse-voting
 GDSCs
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
Message-Id: <20261231-pcie_gdsc_collapse_voting_fix-v1-1-cc69ebb7e075@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAMVGNmsC/yXMQQqDMBBA0avIrBswUYR6FSlBJ2M6RZKQUSmId
 2+qy/cX/wChzCTQVwdk2lk4hgL9qADfY/Ck2BWDqU2nTaNVQibrnaDFuCxjErJ7XDl4O/NX4fT
 sHOq6bRxBeaRMJV//4XVbtulDuP6ncJ4/Dv+vbIEAAAA=
X-Change-ID: 20261231-pcie_gdsc_collapse_voting_fix-cb96dc1043de
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Johan Hovold <johan+linaro@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        Pankaj Patil <pankaj.patil@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798719183; l=2365;
 i=pankaj.patil@oss.qualcomm.com; s=20251121; h=from:subject:message-id;
 bh=hJngB7DG9yl66MNUsCW5KMeQlK0jDOQrb1UPKIcGsWM=;
 b=p808bE/pjNPRBY6ENyQKJJjVKW/RzZmppxX2i2FLybkhgTT4oqmSW1Js1xL48WsDHHU6AGCJO
 xbItiLSHd53D+XD70zzmSpju7XaxS0k/AUu8n7ciDGNLlhIqrnwIoS8
X-Developer-Key: i=pankaj.patil@oss.qualcomm.com; a=ed25519;
 pk=pWpEq/tlX6TaKH1UQolvxjRD+Vdib/sEkb8bH8AL6gc=
X-Proofpoint-ORIG-GUID: b93Lrr8bwivjYjL8hwwUZ1gRPghk1M9r
X-Authority-Analysis: v=2.4 cv=G/uJgNk5 c=1 sm=1 tr=0 ts=6b3646d4 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=Slgq_OjPBmu3df8IqYQA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDA0OCBTYWx0ZWRfX0zxAmQHbdytB
 i4tvH7lx+sbTGjHPQT7VQbe+o96u3/w3Hthe3fEsV5MNHblOrttpEPkqunciEQ07jWdinLofx3h
 wbsmDJgg3IlpSUpUC+0NaK80rdEy1qA=
X-Proofpoint-GUID: b93Lrr8bwivjYjL8hwwUZ1gRPghk1M9r
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDA0OCBTYWx0ZWRfX4VDbt1OqTvbo
 AVqgLXjb6uZjGEMnx5nVvAzf39Dj0cCxUpgycEF7aNIQDOmhpuY8LNSLKWJj4ufCiBTMjXJrCtU
 phROHD4LAw52GUhSdXFI+50TTYsTzxOmwwd9z0uUz6lxypFXILeCodrqEDhGSA/Tb9CGIUJEfwR
 yJcW+Gxdo4Lrnu4dLpsgG3/MkS/nesQDrsg2d4ZipcJeJj0RAwPRVrl26yUWvhUQL1g8GZZYfcp
 2V+9e0kuYGoFG7Q1NeZpNv5NxH8SLfJj0QNtPOfQ3ddSmUXgXAzuMAQ3PBlos2MHryYUE0uWZ0V
 DGcvOfXH9aobOesgIZFqXz2EkmBwZdD46Uf+B1CYeTSt0h4LkaUcOhT7bEylOwYqLFTAlEbxiuR
 LlSOYv7HoXnkcWRzvdkSvZ2UsmUUR1/m0Hc3OqMLS/zpHRaVwm3xbwFqEW9iPA0fEpqrx5uDTJl
 25Hjx2C7rcxAsgrpyGQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_03,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 phishscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 adultscore=0 impostorscore=0 malwarescore=0 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310048

GDSCs that use a separate collapse-vote register (collapse_ctrl/
collapse_mask) are controlled through the APCS vote register instead of
the SW_COLLAPSE bit in GDSCR. The hardware keeps the domain collapsed if
either source requests a collapse, so a stale SW_COLLAPSE bit in GDSCR
keeps the domain off no matter what is written to the vote register.

Deassert SW_COLLAPSE in GDSCR during gdsc_init() for collapse-voting
GDSCs, so that the vote register is the only collapse source

During Glymur CRD boot it's observed that the PCIe 4,5 and 6 GDSCs come
out of reset with SW_COLLAPSE asserted in GDSCR, so the vote placed by
gdsc_update_collapse_bit() never brings the domain up and enabling it
times out:

  gcc_pcie_4_gdsc status stuck at 'off'
  WARNING: drivers/clk/qcom/gdsc.c:192 at gdsc_toggle_logic+0x1a4/0x1c0
  Call trace:
   gdsc_toggle_logic+0x1a4/0x1c0 (P)
   gdsc_enable+0x6c/0x290
   _genpd_power_on+0x18c/0x230
   genpd_power_on+0x1d4/0x3e8
   __genpd_dev_pm_attach+0x148/0x2b8
   genpd_dev_pm_attach+0x70/0x88
   dev_pm_domain_attach+0x80/0x90
   platform_probe+0x54/0xc0

Fixes: 77ea2bd72da4 ("clk: qcom: gdsc: add support for collapse-vote registers")
Signed-off-by: Pankaj Patil <pankaj.patil@oss.qualcomm.com>
---
 drivers/clk/qcom/gdsc.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/drivers/clk/qcom/gdsc.c b/drivers/clk/qcom/gdsc.c
index be9c14eb7b06..9aee5a2eea20 100644
--- a/drivers/clk/qcom/gdsc.c
+++ b/drivers/clk/qcom/gdsc.c
@@ -454,6 +454,19 @@ static int gdsc_init(struct gdsc *sc)
 	if (ret)
 		return ret;
 
+	/*
+	 * Collapse-voting GDSCs are controlled through the APCS vote
+	 * register; the per-GDSC SW_COLLAPSE must be deasserted, as the
+	 * hardware collapses the domain if either source requests it, and
+	 * some platforms come out of reset with SW_COLLAPSE asserted.
+	 */
+	if (sc->collapse_mask) {
+		ret = regmap_update_bits(sc->regmap, sc->gdscr,
+					 SW_COLLAPSE_MASK, 0);
+		if (ret)
+			return ret;
+	}
+
 	/* Force gdsc ON if only ON state is supported */
 	if (sc->pwrsts == PWRSTS_ON) {
 		ret = gdsc_toggle_logic(sc, GDSC_ON, false);

---
base-commit: 7fb701e686ca2395cb196a473617499557d0e56c
change-id: 20261231-pcie_gdsc_collapse_voting_fix-cb96dc1043de

Best regards,
--  
Pankaj Patil <pankaj.patil@oss.qualcomm.com>

