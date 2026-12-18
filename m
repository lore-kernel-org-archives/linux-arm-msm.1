Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797635268;
	b=2PMe4+cHTTGpGp+3gJSn/zSp5mJ3V/qsCeVPiMRHWNnbbBdpHSD52b0aQR766hC0DC7f
	 VNJRz13p2bY18vy6l6fCgPEMOqYY0EhWYGpFS4pTh0Fe+tUnwZyXqvJZauRWvnu4bfMQd
	 VuwyxezfMPSW3Clrm0Bp8mEYBk0fOJ9PMZ+g7avQtun6+PbQ8IcamH4L9eblTcCDX1Y45
	 y+WNcF/XbnpHB+4uqfKn0zo/GR/LnBCGeam4sLKhkwTXCZ7q+K12QIDAD/YwSuqQGD6YK
	 F7JG6vtwXmvHR0ZH+KuxqRR15L/wCs+rpwAqm/2muEkNiVS/vK/Ru4Y0wYx5ctQtfRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635268;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Ne301Im/Hb/QEXXYaXyQ8RF8+hqLmikPum7lUQVMDIE=;
	b=L0B9Q02rkT3MBeoTTpHQKcpvLFqOrpRxiHpqxzXUQUUe/PYJlp2Ke9XQuZimo09H+v1Y
	 f4GtUppgSYbfClSrSGZhfI0HjaLekSssXKbPR8EiuuT+A3lKE4qlGVBkNc0zgj1EpkT6J
	 DSs5N7iFoE5OpfAhwIycBKLJnXr23/IolMOFdtzEKFwb09o3qi8PRPt2amhVO9k0sLjh5
	 d3+Y7dXh28IhRMxh/kYtEzOFZgGdF4bKc513CAmSOlvojgbi0oXVi1Hj5HsjvN1qaPBTG
	 GHsOFA8AVSxo2tAACop/av4k5e3cwO+04uETGr0aNQnyA26Bm2jqwtSafkqivo8D6lA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TthcdL1Q;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QlUi4fnt;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFB76606A69B
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 23:07:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFB76606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TthcdL1Q;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QlUi4fnt
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIJQWkj331576
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 23:07:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Ne301Im/Hb/QEXXYaXyQ8RF8+hqLmikPum7lUQVMDIE=; b=TthcdL1QPMLLaFEd
	K9ixzosaHQT199Y8gvzm+RkfI8tR6ijqxSby6yA+m2irKkP/uUDC0GiFoWd2RbTu
	eqErJhjd3d1Bv3SQaqsP82fQgdN0oIrFfGc1qCupTa+uUJDkHB/8evb2xhuVlxq1
	0H6GAhZ3M2hpe5XynyZ7bOucS8BJ2Q1Fx6+mQyI8QToLAvugJCN0aq9UNVzpkhBM
	mENr47HjZe2WGvmmwYspN7R+1t8C8/X/yq5/cSAaT3UZY9fD0URkOPyKaG9jzdql
	sWfh7SCQKDLHq3Gboc9vXo0MxsZno6jpZNsVx/vHZWjNzf03kV6lkvKrvvaUzUIX
	zKtQpQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfbbrws-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 23:07:46 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f5844e383so465352485a.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 15:07:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797635266; x=1798240066; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ne301Im/Hb/QEXXYaXyQ8RF8+hqLmikPum7lUQVMDIE=;
        b=QlUi4fntNKRF8otFmGtIqxCrBixBAYYUKJyMgyyWCtXKyvir/XUcwJxIG/R851mI+J
         jFOBned30fnGe1Sde+fskM/EOZVwWyTcs2myfxvDsipeZQO+90qmvdq88BhxrCHqpmvZ
         U12bZmqA7eA6lZulKJlY4TqjhNNtJMals2ew8h8Okedn7mG3YByWWPlm2xCPrlVZE7Yx
         Xl5r3xhKHC4L8ym94TnJ6Gl80Sw7mKdFG2UMXo9y3ymV186tVDGdQZ9hk/VUoxtmRPki
         ONXtpIESbMOoEJ3bQ4Bgo/+Twy4Hn2xUDFZeKYibwmjyO+5FgOZfVDv6y33n3UnE/wwh
         U5yQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797635266; x=1798240066;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ne301Im/Hb/QEXXYaXyQ8RF8+hqLmikPum7lUQVMDIE=;
        b=kFQjIA6Ch9A7kroPtWQLdDaqP76ST8iP15SpuHcCLd+CEIfRbj1OTbY1wWpfScp91X
         4LpXsLAc7KpsJ4TDEii0ZCG5Falk/wAD4Ww9uzu57qeuNH1QRZq+Ob1kEfrEp+91llUM
         aVpQaBAFfbsmwkN1e4O4fU4pDPbTN03+ZT7pXpNIe887ZkalahjcHqgHn4OcqFIyb/C1
         6OBmqeI4kjBXS1wURBmwlWCsqLgcH6XdFdoQFGENKfrVxFOcYnYRopM6jbpNy0chVuZo
         58yLRHsPeU5I7OmtUwlqKv0eUCsCxRj14mVmHpGMw+y4EEbEj0CX0n6Au+E9IDoX2762
         nkug==
X-Gm-Message-State: AB4q+uFaK3Q+SvYOy3N6VJMRKb1GhN/Uoww9K6RhzfjtZiNwRN82IJlH
	P2u9YLWFaMVL1HBSKllmEACJ6QL2RS5bFYXGcP/f+7y9JhnsAH1unZGclSFkPoGn/QaVQmy7ZSw
	kMDrBWr0GN7BTjg3dIkRkvVzmvfb8tEEdEpNGN14HERAa8vIs8/+FjaQPxzcSu/FPt5MD
X-Gm-Gg: AZFdTZdaC9z8e8aQMSofIT1DlHW2Ut0BEzWGVQYuOUpqh2AkWdaegBqKFxsbPHYo66L
	rrPehJTRK94u9st/3PUabEmCFG1JP85nPDXLSvhYAlavWtIMUpHVUSeLYFPPtKHF3VrR+RKzgZ4
	1kf+wODslzo620KG1+dTo22gDN6w8wO2SV8b3utkOPzRqjup2dZsK+guRxvyOOh9AmySuZO25V0
	D+Q1cD4GuVdS8sNXVO/Psfy9wjM1Slh9dGXivEN7rlff774u8xlA2hPWmuc6PJD1yW+SeCHGJVI
	hMXiPNXqRC5rmbA8VpfRBkGS3I06hpjrNuMJMik0+9UmHE1GPabcjAAhO8tkZgZoqsJ1CpwI6F9
	/SDE0sDJHtkO6LmfOllzo/1F+Wiek6uoYpTY7NQ0LinimMCDXeczTahvipQzU9G+SqR4WFgLcKe
	FqzGkKF0JAVOh41wnkH/SGMmFMvAWz4M161KJEXz2yLzqrfQpKDBZUnbz6GPSXpVb/rEucapZY
X-Received: by 2002:a05:622a:50e:b0:560:3d47:68bc with SMTP id d75a77b69052e-5606a51c6c0mr1019021cf.42.1797635265941;
        Fri, 18 Dec 2026 15:07:45 -0800 (PST)
X-Received: by 2002:a05:622a:50e:b0:560:3d47:68bc with SMTP id d75a77b69052e-5606a51c6c0mr1018231cf.42.1797635265457;
        Fri, 18 Dec 2026 15:07:45 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.07.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 15:07:44 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:05:24 +0200
Subject: [PATCH v16 40/70] pmdomain: qcom: cpr3-gfx: interpolate the
 MSM8996 open-loop voltages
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
Message-Id: <20261219-cpr3-gfx-v16-40-1c47a84870e3@oss.qualcomm.com>
References: <20261219-cpr3-gfx-v16-0-1c47a84870e3@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-0-1c47a84870e3@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Oleksij Rempel <o.rempel@pengutronix.de>,
        Jon Hunter <jonathanh@nvidia.com>,
        Romain Gantois <romain.gantois@bootlin.com>,
        Robert Marko <robimarko@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Lee Jones <lee@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Ulf Hansson <ulfh@kernel.org>, Viresh Kumar <viresh.kumar@linaro.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
        Ilia Lin <ilia.lin@kernel.org>, Harry Austen <hpausten@protonmail.com>,
        Yassine Oudjana <y.oudjana@protonmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        mfd@lists.linux.dev, linux-clk@vger.kernel.org,
        Krzysztof Kozlowski <krzk@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2308;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=ZHpuTdWUEWSvOTssEkaLAtYdDobOrYVB/S56gkGcxQk=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJbw0L7ZhR1odl7oBXzgL9/qt+fvS1eEyzycz4
 jdfX34pOQeJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW8NAAKCRCLPIo+Aiko
 1aXSB/0a69KMG+Ct9vOzh5dnlv+ZED/4zQhfCdHlv1CGUq6iReZki2iWjuSSbdWakOqHzyRdiZ6
 Qoee2ji7QqyjT78fD/v9IQDIz3CkJ+1Fg1Hyt4rzesYmewu2gduq/aLqiJlwFiWwLmVIU1uezWc
 k2YpM1Dh6F2frELp9Tz/3XvxbRB0j2nvXhtzPSlfOhRG9PrNEh8sq+3HcV6zuu98OKEEC+HxuSi
 BMSWfGTMlQ60h/qUE87ukBJPGrCd/VbjhNPAX7ZFvK7+oQKs9VjxJO1XmpcauKx1RAmqS+8v/qX
 l4PFIQmz4TQ71M9tZ5noba64ivDR33fEMX7QdGRLmfsrnnMv
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: irZhTwffVNIMrLUutHON8g45e9G3a-7D
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfXxG0B4KGF7EyX
 W9eqyuO0p1Z5w2mzsAgifijHxmpKBrnnLaMiIdwBew4S0IiBzY6pBosQcpQjx7chz6+gwCwzMc5
 rKk2O8J5VAHaTGMnPwX6Ypz9dCxYVfA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX1WXrfl39sgTi
 3RtcmgnUmWquWQRt4qjDtfHdWHi6tfi/Wgb+0L/EOiwtQcXzbHf0O9QKevDg4+v2KbtIxAiNOdM
 wXU1q12QssokN05FVAbXL4lf1b/yuYX0P4m+dlZZFkJrXtZBA0SlhYjTsBxGaNQQQhH89sM+ud/
 pUSA6r3Mp0BAc8HserJdQIoXw7Ou80bxLmboaZtIdX6V90aNznSiGfW7SsOzz4FxuOHfN7eNRtb
 AjpK9FAEPmDCYlt0UGL+LqEDg5CDOF5uI64VSPglyK6jBqnjRttSUvD5TKHJd84t4TdYkAD/m4T
 w5eZjFb4tdLKZ/8asuYAmVUIS+SiOAnlYnhXzGz6W9HBEUepD4zaU3xEZ3u//Rbj6ygFjPa53dY
 mcuc3quajzxv+QCq/LCN8S4P14Ds2mQjvFKlrCLW9CE1vWN5YxdmrO1FEn0kgm7s9/K11P20po0
 6e9A4IWYJZAcFfSZsJw==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b25bcc2 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=OPWHjpX3Lb4__j16PEoA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: irZhTwffVNIMrLUutHON8g45e9G3a-7D
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180092

MSM8996 and MSM8996Pro run every corner at the open-loop voltage of the
highest corner of its fuse corner, with the fuse corner limit as the
ceiling. The corners below the top of a fuse corner run too high: at
214 MHz the voltage may reach 745 mV, where the vendor kernel never
goes above 670 mV.

The vendor kernel interpolates the open-loop voltages between the fuse
corners on both, and caps each corner with its own ceiling, the same as
on MSM8998. Do the same, with the vendor ceilings.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/pmdomain/qcom/cpr3-gfx.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/drivers/pmdomain/qcom/cpr3-gfx.c b/drivers/pmdomain/qcom/cpr3-gfx.c
index d0322ac87121..e45c3fed4984 100644
--- a/drivers/pmdomain/qcom/cpr3-gfx.c
+++ b/drivers/pmdomain/qcom/cpr3-gfx.c
@@ -928,6 +928,17 @@ static const int msm8996_gfx_oloop_adjust[][CPR_GFX_NUM_FUSE_CORNERS] = {
 	{ -70000,      0,      0,      0 },
 };
 
+/* One row per fusing revision group */
+static const int msm8996_gfx_ceiling[] = {
+	670000, 670000, 745000, 825000, 905000, 960000, 1015000,
+	670000, 670000, 745000, 825000, 905000, 960000, 1015000,
+	670000, 670000, 745000, 825000, 905000, 960000, 1015000,
+};
+
+static const int msm8996pro_gfx_ceiling[] = {
+	670000, 670000, 745000, 825000, 905000, 960000, 1015000, 1065000,
+};
+
 static const int msm8996pro_gfx_oloop_adjust[][CPR_GFX_NUM_FUSE_CORNERS] = {
 	{ -85000, -15000, -15000, -40000 },
 };
@@ -1098,6 +1109,9 @@ static const struct cpr_desc msm8996_gfx_cpr_desc = {
 	.vreg_step_fixed = 5000,
 	.oloop_adjust = msm8996_gfx_oloop_adjust,
 	.rev_group = { 0, 1, 1, 2, 2, 2, 2, 2 },
+	.num_corners = ARRAY_SIZE(msm8996_gfx_level_fuse_corner),
+	.ceiling = msm8996_gfx_ceiling,
+	.interpolate = true,
 	.cl = &msm8996_gfx_cl_desc,
 	.aging = {
 		.sensor = {
@@ -1202,6 +1216,9 @@ static const struct cpr_desc msm8996pro_gfx_cpr_desc = {
 	.cpr_max_voltage = 1065000,
 	.vreg_step_fixed = 5000,
 	.oloop_adjust = msm8996pro_gfx_oloop_adjust,
+	.num_corners = ARRAY_SIZE(msm8996pro_gfx_level_fuse_corner),
+	.ceiling = msm8996pro_gfx_ceiling,
+	.interpolate = true,
 	.cl = &msm8996pro_gfx_cl_desc,
 	.aging = {
 		.sensor = {

-- 
2.47.3

