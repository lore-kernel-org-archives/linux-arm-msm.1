Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797635230;
	b=JiPGY+l1RGYDHdlEgMkp0uzj26ydMfTGvnww36OOcwH7QAY1QXJR6UoPbRuYnIwVZRi8
	 WXMNjFJNIviUgWbTd/wsHSODsG9ZHu6P2ejepZjFIfJ94shi+BPnPGS1fgWAVRyKOLiUJ
	 xwOwW2/9fR9Mt18d46AtD1F3A4q9ch+1617o82W/pGkVPiS39awSJbrlUvus+rLfM7acW
	 T912EBIluwR8IERctxQWgZjLupSECl/Vy+yrToO5wn7+H1Okb8lPNg9qrVL78M3mMIjrY
	 pRZFfTFdS36c7QN6isBzjBbWwxp0Wu162Ut1CqlDGlyetDh7FG3BYbMstdF26+L+MSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635230;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=SZDdb2msq5zH75ZYdmK4owbCkyXTkClfeZEaHr1HyXE=;
	b=D/KSs5W3aSJso0r+lpQQ4DQNpGIN9BPoTlBlnSvEFSwDGCk2cI3/Yv0jWUL3FFbxZ9Lq
	 U7ighUjX+iWG71CXTitVbmaqamuYupri9VSornYoHRG0rl1/VAed2OwIR0Rye3/PgxKU0
	 BmM7yYEwr63Z+gOfo0jJDhYlrczXMU/TF+QhTzw2lU/gEEVuB0KUEL/jjEXW2rH/2uDl1
	 n+PTjk+NKZeKZIv9WcN5Sg8+nzaavazxYd0idCgdgSsNT+n2bZGCB4XFoRdL305x+6qCW
	 jU6eVoEpvZ441S0O2lec8YCcmvT6nIZVkA+RkOvJ9Z6lXd2F3AAqsgMWQ5kME6Fe1DQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QQJi6DwE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AZ5+Ak9C;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 604E9606A33A
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 23:07:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 604E9606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QQJi6DwE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AZ5+Ak9C
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIJXIq53158647
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 23:07:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	SZDdb2msq5zH75ZYdmK4owbCkyXTkClfeZEaHr1HyXE=; b=QQJi6DwEQkAvOJmm
	+fzHVNBgxhCRVn/jkV3Lv2I+YzQTTeeHWEQkGCbLaj63C1xwBMLnVIaLSLzVIj0c
	Cbo+pI1bSHTXxUtdLUsuazoS/xjaIIGiT5kP90nB9GQariLTU8nZNvYxjnDKd8pi
	xYUzpWPtinURmr3AAihPc3SwbyQ7TqAVONz06/VE8RTufVRvKjfmPEQ6UIhshzBd
	AcCTdgAx/sqLB8hvCozbJAaKbCfrVaSGD15bYSXbgjVuw17kJWSoWhvs5TJMZDUj
	HwfZ7e0DcR1wsutuVr9MLtUO55XPFB/c2uYDvYWW8Js66HQIu4mD5Y7HUOfymOPS
	ngqtyg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnb3c8m3f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 23:07:07 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94ff1ac3a60so234306185a.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 15:07:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797635227; x=1798240027; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SZDdb2msq5zH75ZYdmK4owbCkyXTkClfeZEaHr1HyXE=;
        b=AZ5+Ak9C0cmRYZbR+CSlwkc1yF1SOOHXUIIVxze5su17+MVXuytst37slUStHmstk7
         cqp45EQK8FnYXh14UpIRXEAFxtm6f2/0ECutlGO6mI7FUqisRjtDUTYNpZ60N4TDEEDE
         G39h0C6PKYwEBPkkk4QoYc0hMNNI3H/W8p8NQmpIyyNXiegDuGA3Wr70ERItGjhtx0TM
         MB/eJEgFqWgZW4tW+i6nUQ5U119AUYCDFQviaGmj1OFREOsXJlp2cfua0Z6INaNfMz8k
         cOo/xiE/1UMgj8RUbTR5xDXKR2xHCIhfl5DYcodf1dWGa54dZqsc9CsXk8m7/2yKKCuX
         Mg1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797635227; x=1798240027;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SZDdb2msq5zH75ZYdmK4owbCkyXTkClfeZEaHr1HyXE=;
        b=QhJVvPri1+FK92Bn4nHz6bN+Z/Bg4t+HW39BZjiwgh0aOlrGDhhxywasUdPfBkYkiL
         U/CK8CgqbU/yPdUEf8w7yqYsLs2xvfN+NufecfTgBuvQI6MK0imgMa+f9jAp7EnwQpzn
         EM1gD94/MBfbt0M8msGCdOK6ipwuhNNfHpNsfJdo+2GTKhbsVWAzBLczuNEDKQj7bgma
         Hk0Tf8jZW1xdX4JBBFt9zBMEvafDQe86n10sH7jmPiuqGHefe28m0Hh+Sj1LiT/6C3iP
         c0c0x+RMltI7hdSrUgF1LnzvzBJg142WmJqL1XERj71XWKEfNtD3i0RaUQxbicHn9Qio
         vXWQ==
X-Gm-Message-State: AB4q+uH+CGkF7lKEPWwN2uohQmp1vh9Fjc/TpFpqdZdK+iYRk+qF9CIL
	fQOhkE0h5cp6g8xoJLu5PAU2qeWRtqes7ZzE48IHnv1jNrvA6iMKqxun09gJ9YnPENCLYTLSbFr
	g9FsUi2ZoYxbgglrCz7nlfD0x2xGxgPi3jVlPaJkKTkWI5mur2LVxnJn2z4S/KAcjt2mP
X-Gm-Gg: AZFdTZfIZ4gDyNxDJeFATTkAte/MP0HBspP5lCY3ct1EX603dkQVo/XTCdhYQXhdJ3N
	L5amr9XcKXMjM11hiVrZyCZ6XOBBacBBzYDlGPPStAClgiqKTQ2F8wlaXCp6R1hhgLyuXcB2syP
	Mlu9BvcFDE3zRc3huDDhASODyatbdidJ4LCcgnyYLzJqPaf3Q2GRdm31agZBHKvg14hS5wAdjXL
	OB2/5IJJMyoeyFQUOye4/C+Zi259dArO53RSOVSh8xMCphCmmWCApdeFYFBF5gzh3R4JkINfyE7
	hfm09D4k3Pomy1uBzAfZrpNNjwWmk4vSOJ3oxzhYHSUUarh6gN6k90x/TAq/OG8Q9snjG3mpw/r
	uJY5JDsvsbCzJHPokDI47QLK1vN3tW81lHrg9kEWDwsUfhSF43KYFSjyWI7tD+cdc3fn3gMXiDq
	GWYLSLCCgjmTcV9hga30Dr74ao0B4zj4znPTADc32QVEXdhh8Oblz8OCn3QDVt4B4+bxeH8vPd
X-Received: by 2002:a05:620a:d85:b0:93f:4a02:ed99 with SMTP id af79cd13be357-9515c3458c4mr293891785a.20.1797635226878;
        Fri, 18 Dec 2026 15:07:06 -0800 (PST)
X-Received: by 2002:a05:620a:d85:b0:93f:4a02:ed99 with SMTP id af79cd13be357-9515c3458c4mr293884585a.20.1797635226329;
        Fri, 18 Dec 2026 15:07:06 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.07.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 15:07:03 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:05:08 +0200
Subject: [PATCH v16 24/70] pmdomain: qcom: cpr-common: look the frequency
 up in the consumer's speed bin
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
Message-Id: <20261219-cpr3-gfx-v16-24-1c47a84870e3@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2311;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=8vd9lwMdtsHcTPHaayDFX+UxBcde7y9vsUETTSbh7W0=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJbwqKVi6iYO7aUSCW1EpBa2C7uf6xnCNBoIs/
 LGvChsGABCJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW8KgAKCRCLPIo+Aiko
 1ekWB/4i+szwstk+WvV7DDh+d+etWRfz8Dw73FCXBmKFqSsTsvBFn+A9/Fl+TVX+7rEPieZw61X
 uV8SRDBI3LNslG35dIZSZb/kN11i4iNWNfg2MeQh0W0tHBoNP22vCu7lu7nfqRJ6Fayr64KBvGP
 N9kkRt6GZ59Z3D/7tTe3iOa0QdyH6kOfnBMMu0QDPPSKDS9DBU8tRL9enS+d4czAeBYwdSvKDYv
 9kqrw+y/XkjDBGSMRqI3Ys5YkBRNmEw+lVPkiUIIzTUd+vjEDAMDiIo/cKpW0yzSXnWVGRFI60J
 TVrkOgELWv0mIxGb5sTAdCEncR1NqvDIqS2lVVqn9/py18yf
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: 3kIzzpLlLizSubep-2YGVeTQgmMFGfHx
X-Authority-Analysis: v=2.4 cv=Sa9i5fRu c=1 sm=1 tr=0 ts=6b25bc9b cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=hroLj8mE8pEiJD6meUoA:9 a=0bXxn9q0MV6snEgNplNhOjQmxlI=:19 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-GUID: 3kIzzpLlLizSubep-2YGVeTQgmMFGfHx
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX+cmKrif6Gyeu
 7SqHlehkvpHMLdAwkF1Mq4kDa1JSVH9epfWJaCMV0KphAv1FEXpvb0rrG+QTwa3TzxjZ744JHYT
 4SZJQeBUuShvL/xLjDw0bVrB+4aINEI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX6eLG89AHl8el
 MAZfdKdwbW/GIGaCgw/NehQbzjXSXi7JeeqKz+uHFo/FpOmdWtSlI6UIPmvV+ibM+djucHbLZVm
 cDkA6HXDrxQQhU1SKMyIx2T2fETd+fZZFipDyBsLTeOlgpC3EOefSTsawmvOn7KPabtqMsQSDWj
 w9d2y3DgtS0fy+FzmgmpU6Rod3OjLs8UoaeKjURhcKuqoQnegxmzb+dsIxiGhkcDd286e9ZQ8rp
 Ki8M8SbSLt8eNmLPgYLBe7TtAQ7eddaNLmoz2uo/I7w+CeNCoksRFpc95VvRPgaBUJ2q7VBS/Aa
 YaQpZjqS01i6+kPhzeLr6JOzmG2qSh7qcl4iKQInloyG8uv5BvFYmMgU0JqoBzH5/St8iy8SOiG
 7FFytmcjVYFv+7btPtbeD56shLLNdebslF+lQd9VYioNMiOpwog7GXa482rEWiGP1SHE88jDABQ
 8wvl0PeI/HPGBAMyczQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 spamscore=0 malwarescore=0 bulkscore=0 lowpriorityscore=0
 priorityscore=1501 suspectscore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180092

cpr_get_opp_hz_for_req() returns the rate of the first consumer OPP node
requiring a given CPR level. With per-speed-bin CPU OPP tables, the same
level can be required by OPPs of several bins at different rates, and
the first node found may belong to a bin this part doesn't have. The
corner then gets the wrong frequency and its interpolated voltage is
wrong.

Only accept the node the consumer actually kept for this part, when the
consumer's OPP table has been populated.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/pmdomain/qcom/cpr-common.c | 29 +++++++++++++++++++++++++----
 1 file changed, 25 insertions(+), 4 deletions(-)

diff --git a/drivers/pmdomain/qcom/cpr-common.c b/drivers/pmdomain/qcom/cpr-common.c
index 35724815147f..af8d15355ece 100644
--- a/drivers/pmdomain/qcom/cpr-common.c
+++ b/drivers/pmdomain/qcom/cpr-common.c
@@ -234,6 +234,7 @@ u64 cpr_get_opp_hz_for_req(struct dev_pm_opp *ref,
 	struct device_node *ref_np __free(device_node) = NULL;
 	struct device_node *desc_np __free(device_node) =
 		dev_pm_opp_of_get_opp_desc_node(cpu_dev);
+	bool filter;
 
 	if (!desc_np)
 		return 0;
@@ -242,16 +243,36 @@ u64 cpr_get_opp_hz_for_req(struct dev_pm_opp *ref,
 	if (!ref_np)
 		return 0;
 
+	filter = dev_pm_opp_get_opp_count(cpu_dev) > 0;
+
 	for_each_available_child_of_node_scoped(desc_np, child_np) {
 		struct device_node *child_req_np __free(device_node) =
 			of_parse_phandle(child_np, "required-opps", 0);
+		struct device_node *opp_np;
+		struct dev_pm_opp *opp;
+		u64 rate = 0;
 
-		if (child_req_np == ref_np) {
-			u64 rate = 0;
+		if (child_req_np != ref_np)
+			continue;
 
-			of_property_read_u64(child_np, "opp-hz", &rate);
+		of_property_read_u64(child_np, "opp-hz", &rate);
+		if (!filter)
+			return rate;
+
+		/*
+		 * Speed bins may map different frequencies to the same level,
+		 * or the same frequency to different levels: only the OPP the
+		 * consumer kept for this part counts.
+		 */
+		opp = dev_pm_opp_find_freq_exact(cpu_dev, rate, true);
+		if (IS_ERR(opp))
+			continue;
+
+		opp_np = dev_pm_opp_get_of_node(opp);
+		dev_pm_opp_put(opp);
+		of_node_put(opp_np);
+		if (opp_np == child_np)
 			return rate;
-		}
 	}
 
 	return 0;

-- 
2.47.3

