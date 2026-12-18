Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797635156;
	b=iKiir4wFimmE6hSeV0QxTY1wnpMxrt4gzr5chYInYJRtQ3+M5BlM+Mx/ahZ4A7L1yvWx
	 3XsntcSpHOQ+QDIqK+9tmqy3mA990YiV8gQ+hHnsg42FOuxQOfdQueJrYOPVOnAYPeJ9j
	 GXVceSmuqjLeGYjFDJ0sSznHhPLtCLg/B3HULOeuaj6OJcIv7SHk3W8wx34fQ0MDAilra
	 GMAe4TwWFooeGr6sKHb2nO8LsuDGeWA51mngG24ABqSXOqigWIcAaqC25AktgT5KngqwH
	 TbkGXVQE0gPoKcdiih0w+4u0xGfJv90aCEnnQ7qjOPd1GUnuzdpbDFXf7t3zzfUzJOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635156;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=EMUxELoNfcu9AOCCeTwEaaMplnemlIpUvxEnVZOeZzY=;
	b=2VedZH4ClW+9BCWvG0TJeHLOEO/yqVp25vCQ1G5AjTrhWlTxXywaammQV4iknzh8Htpi
	 XSC10zz/bjXNfSwWYjfcGQHD+56q+Jlz8820vWaOG1T4EF+xcUnIeGqv1WSl0acv+W/Bk
	 DAsw1Zvi8Lq/x7aL4XZetK7OUkb22zOZ5DsnTjlsXGuck4cj25n//X7lEvn/VFtTaxSW3
	 zaRXCXFaqQEYFPMYLLNVC8po7Blg7y0teTy8MZjB4pJYUyoBGsC1XqFbbKcdDUO4UnG62
	 DhdJB/SmnErHJBdFs1h4JjrT08v9nDzOKNXI4oxdJw63X6DG4GsCUrGdJ7Z8Jj3lnCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WKgLUcFi;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FZtlLq51;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C145606A682
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 23:05:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C145606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WKgLUcFi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FZtlLq51
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIKrABR787524
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 23:05:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	EMUxELoNfcu9AOCCeTwEaaMplnemlIpUvxEnVZOeZzY=; b=WKgLUcFiDds9CuTi
	0zn2vWeZPhksx5Y7ZTS1NJgHOTsArKyA+cU10rE9IasvH9+TvfzZ05iuRGjEr5ob
	s53Krf0HrXzRjUeg3O2ZYmOgi0FLcWPq3jOaJg6oqWxgMGPzJkcWigj1xotUuWPE
	yozs6u/r2r0dXAsD0N+xU6jQzeOH2eb9jVvvCzFbVDx48NpnYn2dWHyc2EOaGyhk
	VFHmxUsxuoUmKH7hZcf4CED/WC3WTjbXSx2b5mEeHkcGgW30j5vMccntj91AelEg
	5vyf6pkoeHM+uCqI14nccqdB9xjfZhbXSQtzvTFUW++tP4r+nrgTmpRGYZaBNnck
	9GN4vg==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnc8m0ccy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 23:05:54 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7db2b6d1803so1942051137.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 15:05:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797635153; x=1798239953; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EMUxELoNfcu9AOCCeTwEaaMplnemlIpUvxEnVZOeZzY=;
        b=FZtlLq510vj6p2+/7B+oQKpiB7qjAT23o4s3tkWCk1sqnnin7UJI7uzzPtP7jSSPLo
         TCekGHyXbgnh7ddr1Uihy3uFthBMOki6v2vNXZrcoMjTXfEORazavwaboFa+KJcacegm
         m/gr36mAw0qvlUNgozbt+z0AABwhUxpeWvo2NyYa3+veJSn9Y5qmdHoZq3jhycbzRQex
         f1HRdCge63AkDl5iYqw6dkdO38QbiN6lHp2jIbMiR3IPh1nzIeJl+7DTkZWERCJmTpO4
         5JRnnxbMcOJfzt0cJ7GIlRK/QHozzQdDC138IDSyD18WoAYnb64xvz7t9kNgAPuMP/bk
         Ryuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797635153; x=1798239953;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EMUxELoNfcu9AOCCeTwEaaMplnemlIpUvxEnVZOeZzY=;
        b=2CkkIjqfcYNEgpn7FL2DwMU75XMleDTtbd1f63BAn+Jvh1VNPDj3VSmscyXrwwfIA3
         nKvpDT5IkbKi0Fr24xE0w5lDFwNgSvsZFeYmO+uzKukTYvJQW9FYqJZlYjTVTObbPjoq
         oCER6j+UbXIhzDhAXr1ldlHQc2g2jzRt1YA9Sp0sRKu4LrFEiTUplxf2bLR9dkJmygxw
         uzE0IhI7RTHnulgkCWV9f7rr4f9TudZW/WbkgLJZoDN9/3ZhKW6kAVPFPwFKll5DJuID
         ZsepYGnLsuvpbBp3CmeBJwMhhl8C629SU442KyrWVBaasCGLqCPRITImRdKoG8U8S6Gv
         rjSQ==
X-Gm-Message-State: AB4q+uEGnpZxtzdXcg62jThxVJ5tAAP92Bgen9xwuba/z5egdF9dH0QD
	nBo0fCa1kDkd19dSfRWYJNM1HDjX++Rgdq8WX2KPO6DyT8RFfIbMg4WbytTiVv0k8N6qBrLiflC
	hTfpz4HOHSZmT0c+3hEzo+nGuZHt4yXxmDW6HV0iBSRozmZnKeNT7FjVsxddLnG2lgpRp
X-Gm-Gg: AZFdTZfTadAZWSEgXthpMIdITeVcA4OWaf/uJO/NMAOFHvHExotOc2z99KfxFWG2b9c
	LwHx9VHlDO2cSlJZb7DpL7eMU8f5n9lvGMtjIimqUF1pGf6/4ANZf+GJXFC0G2ddI/hhSH2rxMt
	WTkrkjiet1jxfZC3s3Bsd6dtORQl28o3yjEdF+iUzdo5SUi1Yt4bWk/RvAZdE6yXcfx+Z0INw9Y
	gv+p+32VVMvdjJYsDCfjEjKv2I0qs2OZvQfTlB0oxG7jfmzHR+ktaA1FDqIUdrSwr2wCEX8n+j8
	ZOfdlxyShhBKoo6YTCGAJOqNpuStXDpRWmiOqDi+577NiKbSWcpIhel8v1dG5l9MU671ksAWUSG
	qQngNbZClXZa4TBeALQqCj56AxXdEKSPVeLLPC1iExD2U7XIDUaAUVhZuRgPlnCHJhiyVdLQnrc
	wSXua2zFFYFg8VjxNkqYCl5V0F19pKpN5wHGMnTs8LGrxSePsK2xUclg+NnnoJjD+Nx7OwrtQY
X-Received: by 2002:a05:6102:50a9:b0:7cc:2674:b78c with SMTP id ada2fe7eead31-7dd9088b640mr57948137.7.1797635153460;
        Fri, 18 Dec 2026 15:05:53 -0800 (PST)
X-Received: by 2002:a05:6102:50a9:b0:7cc:2674:b78c with SMTP id ada2fe7eead31-7dd9088b640mr57905137.7.1797635152966;
        Fri, 18 Dec 2026 15:05:52 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.05.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 15:05:51 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:04:47 +0200
Subject: [PATCH v16 03/70] drm/msm/a5xx: support the GX and rail power
 domains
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
Message-Id: <20261219-cpr3-gfx-v16-3-1c47a84870e3@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4894;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=wkZx0LCRpKnDMPE1sniD+Y7Gmv6TfL1AjxYdz0K5ziU=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJbweK/J4w7goCvGEkrmq/qU2+ove9dcIyY6On
 k2J9lC5OHaJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW8HgAKCRCLPIo+Aiko
 1RQCB/9k6UOiRZ4dxpoXVXpf1FI25mlp7YIgJ7ZthGS6XcBpFd55W2LtDC9JLb/CCdNOL7jc7I7
 +2hBpyeCaYkmtJCr7IUMP2XI3X86DxeboFEfAaoRr1Ds/97gIbQbJlvNRUVSCm3M29gt39hcUBI
 jh+d/626PsmRwBJkJdtu9rruthtaGBF8vsHhYcJdxdnzqLsucTj5aEyRJCMSKYLpN2Gu+ia7dOk
 yZ9CpFM7Obx0MM22Fq1Q9kSkK6hpOPYNu10/FO0y9qgx+vum964IzfMySWVav+tj8X3OInPpTOu
 zGnKf+uMtQoIH4vjiPEIu1iswg9baPPvGXFXvurVlIsRjb1G
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=Pp8G/AM3 c=1 sm=1 tr=0 ts=6b25bc52 cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=ESk8hxclHPqSj6xnV9UA:9 a=QEXdDO2ut3YA:10 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-GUID: R5x_NsoX9vBVhaOywCmyxJGqMM7VYRsa
X-Proofpoint-ORIG-GUID: R5x_NsoX9vBVhaOywCmyxJGqMM7VYRsa
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX6YGzTzdWiHfo
 lUjQfyUfSzD5FCr8KdvMZjnBrEk4/PTn50zh8FA6gc+eo+0NKiBNnokdaW9vGbG4RfnwlTkcnLA
 5hN7cKxkvilK0OYF6FuG8sOB/2a/y0MhnxI4Ax1SjgerIPnVyUch8PPeWwpreA47X33leLOsTeP
 9PRwcnRwUBa64Kmry4k42PoWHZl8SdV0KchTVhB+AqwVDYIvOqwioAJYs7uao13rd51QzLGuYxC
 2WXRN3V1LJ3U5wREdU9wkzqtGli03aDK85dXyuODfX1jyl78fSu2WuAulFZNwOzihpKnf6RucKN
 gYvrFZ2xQg/UYrobYTt8+/cujEwQy6TfmWu4uFrZvBhYt1y1lDOrS+PoYDItKoDxPg5vxovRPqE
 O7wkvqQJZLU6VdcikyrNnRBj4TOCA9tpLe73Pfsp6jaVZ13fRnulyKXN0UWIwbsfE8JKCqyxjEL
 Cj6yzNv9/gg7uNoqc9Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX3fWYygqmA55h
 /irKy8eybE5KUjp6uaAoYYCFa7150mqyvXIe0m+ox0ywxDLuKVSsJe0oK00pA6flBBfRhHOn15n
 TmCXSpjy2wbkTowfPmTg9M625j0N/h0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 suspectscore=0 clxscore=1015 impostorscore=0
 spamscore=0 adultscore=0 priorityscore=1501 lowpriorityscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180092

With voltage scaling the A5xx GPU needs three power domains: the GX
GDSC plus the performance domains of its rail and of MX that carry the
per-frequency level votes. The rail is the CPR domain on MSM8996 and
MSM8998 and the GFX memory accelerator one on SDM630/SDM660. When the DT
lists several power domains, the driver core attaches none of them, so
the GPU never powers up.

Attach the GX domain by name and control it manually around runtime
suspend and resume, and hand every other named domain to the OPP core
so that every frequency change votes the levels listed in the OPP
table's required-opps.

DTs with at most one power domain keep the current behaviour: the core
attaches GX as the device power domain and the new code stays inactive,
so older device trees continue to work unchanged.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/adreno/a5xx_gpu.c | 60 ++++++++++++++++++++++++++++++++++-
 drivers/gpu/drm/msm/adreno/a5xx_gpu.h |  2 ++
 2 files changed, 61 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/msm/adreno/a5xx_gpu.c b/drivers/gpu/drm/msm/adreno/a5xx_gpu.c
index 647628cc772e..d31d11ddd34a 100644
--- a/drivers/gpu/drm/msm/adreno/a5xx_gpu.c
+++ b/drivers/gpu/drm/msm/adreno/a5xx_gpu.c
@@ -6,6 +6,7 @@
 #include <linux/types.h>
 #include <linux/cpumask.h>
 #include <linux/firmware/qcom/qcom_pas.h>
+#include <linux/pm_domain.h>
 #include <linux/pm_opp.h>
 #include <linux/nvmem-consumer.h>
 #include <linux/slab.h>
@@ -1064,6 +1065,9 @@ static void a5xx_destroy(struct msm_gpu *gpu)
 
 	DBG("%s", gpu->name);
 
+	if (a5xx_gpu->gxpd)
+		dev_pm_domain_detach(a5xx_gpu->gxpd, true);
+
 	a5xx_preempt_fini(gpu);
 
 	if (a5xx_gpu->pm4_bo) {
@@ -1383,12 +1387,23 @@ static void a5xx_dump(struct msm_gpu *gpu)
 static int a5xx_pm_resume(struct msm_gpu *gpu)
 {
 	struct adreno_gpu *adreno_gpu = to_adreno_gpu(gpu);
+	struct a5xx_gpu *a5xx_gpu = to_a5xx_gpu(adreno_gpu);
 	int ret;
 
+	/* Power the GX domain up first when it is under manual control */
+	if (a5xx_gpu->gxpd) {
+		ret = pm_runtime_resume_and_get(a5xx_gpu->gxpd);
+		if (ret < 0)
+			return ret;
+	}
+
 	/* Turn on the core power */
 	ret = msm_gpu_pm_resume(gpu);
-	if (ret)
+	if (ret) {
+		if (a5xx_gpu->gxpd)
+			pm_runtime_put_sync(a5xx_gpu->gxpd);
 		return ret;
+	}
 
 	/* Adreno 505, 506, 508, 509, 510, 512 needs manual RBBM sus/res control */
 	if (!(adreno_is_a530(adreno_gpu) || adreno_is_a540(adreno_gpu))) {
@@ -1429,6 +1444,8 @@ static int a5xx_pm_resume(struct msm_gpu *gpu)
 
 err_suspend:
 	msm_gpu_pm_suspend(gpu);
+	if (a5xx_gpu->gxpd)
+		pm_runtime_put_sync(a5xx_gpu->gxpd);
 
 	return ret;
 }
@@ -1465,6 +1482,9 @@ static int a5xx_pm_suspend(struct msm_gpu *gpu)
 	if (ret)
 		return ret;
 
+	if (a5xx_gpu->gxpd)
+		pm_runtime_put_sync(a5xx_gpu->gxpd);
+
 	if (a5xx_gpu->has_whereami)
 		for (i = 0; i < gpu->nr_rings; i++)
 			a5xx_gpu->shadow[i] = 0;
@@ -1848,6 +1868,44 @@ static struct msm_gpu *a5xx_gpu_init(struct drm_device *dev)
 	if (config->info->revn == 510)
 		nr_rings = 1;
 
+	/* With several power domains the core attaches none of them */
+	if (of_count_phandle_with_args(pdev->dev.of_node, "power-domains",
+				       "#power-domain-cells") > 1) {
+		const char *names[4], *perf_pds[3];
+		struct dev_pm_domain_attach_data perf_data = {
+			.pd_names = perf_pds,
+			.pd_flags = PD_FLAG_DEV_LINK_ON | PD_FLAG_REQUIRED_OPP,
+		};
+		struct device *pd;
+		int i, n;
+
+		/* Every domain but GX carries the rail levels of the OPPs */
+		n = of_property_read_string_array(pdev->dev.of_node,
+						  "power-domain-names",
+						  names, ARRAY_SIZE(names));
+		for (i = 0; i < n; i++) {
+			if (strcmp(names[i], "gx") &&
+			    perf_data.num_pd_names < ARRAY_SIZE(perf_pds))
+				perf_pds[perf_data.num_pd_names++] = names[i];
+		}
+
+		pd = dev_pm_domain_attach_by_name(&pdev->dev, "gx");
+		if (IS_ERR_OR_NULL(pd)) {
+			kfree(a5xx_gpu);
+			return pd ? ERR_CAST(pd) : ERR_PTR(-ENODEV);
+		}
+
+		a5xx_gpu->gxpd = pd;
+
+		ret = devm_pm_domain_attach_list(&pdev->dev, &perf_data,
+						 &a5xx_gpu->pd_list);
+		if (ret < 0) {
+			dev_pm_domain_detach(pd, true);
+			kfree(a5xx_gpu);
+			return ERR_PTR(ret);
+		}
+	}
+
 	ret = adreno_gpu_init(dev, pdev, adreno_gpu, config->info->funcs, nr_rings);
 	if (ret) {
 		a5xx_destroy(&(a5xx_gpu->base.base));
diff --git a/drivers/gpu/drm/msm/adreno/a5xx_gpu.h b/drivers/gpu/drm/msm/adreno/a5xx_gpu.h
index fb05f1ca3e81..42dbcfdade46 100644
--- a/drivers/gpu/drm/msm/adreno/a5xx_gpu.h
+++ b/drivers/gpu/drm/msm/adreno/a5xx_gpu.h
@@ -14,6 +14,8 @@
 
 struct a5xx_gpu {
 	struct adreno_gpu base;
+	struct device *gxpd;
+	struct dev_pm_domain_list *pd_list;
 
 	struct drm_gem_object *pm4_bo;
 	uint64_t pm4_iova;

-- 
2.47.3

