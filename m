Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797635169;
	b=M56VoYoEVUztnefsGa0xXairg3nTogVOPyOxjXLhT5sv290OU+jBKT1ycMhYZOvehN4o
	 VFlY2QoLr+JQlVYxZQDyRw/0fRfztLI6mk0JVO8Kaojk7pEc5FRTB4IgpvgWreV/cHwqG
	 SYKSoqR4IDB7ABQvRwD0pVoCDCWOKtpygTDc3tFOKLbra1zwsg/IX7fEYeF1jI1XrMkKW
	 8kmeg6N70xo38Lnx10o4zjweK+vxiOd6QMYjEAWgheENPTZTkL4+5QhNRhnf+/kRqqDgD
	 KWx4Y7uSnqTea7smWyDyHvb3yUhKLhtTrzEQoeoAll4nzZ62CsYAm23qnhEo+D0LNbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635169;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=4wFnQAtvOZ3sek7Ij4SQb3z83E6DjmC3p9rMdeLNOQY=;
	b=5A7Vp7aEjezBHnOtFUW5GHzXk7gRSylvzaBgfN7OCAkiXVFXNHGq1IOVIO57jhoNQ+bu
	 eumM9NiI2o8BYzI4dI+ycljeWXgZL9ywpQi7rkwsAl8zt6geuH9F41ib2Cw4krq8qQxmG
	 BQY01Ev0JxaFbs6ltG2/UhajGM5Ufv4RK6TVPWxnbMxj7ESd434B2LoJbs4HSyCjaeebP
	 EaIl7EoIMsWirMWrCnlRKVxhpqVa5XnKmg7RGB2z4k305p8MTK0Bma+csRrLUQ+V93ZZR
	 Hwto2kPQ9JD7bx6maVArWi4hls9oFlmptjRa4GvLPVISdleIavP8GcQXwRAgmxif5DA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oFR+1F2k;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WmefmIL1;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63E56606A68C
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 23:06:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63E56606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oFR+1F2k;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WmefmIL1
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIJQTCZ3678689
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 23:06:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	4wFnQAtvOZ3sek7Ij4SQb3z83E6DjmC3p9rMdeLNOQY=; b=oFR+1F2kf7Zynlt5
	E7sKZl/bewzfftK8OHbzRPTb2hV8IWkJzr+3SLhxZ2T20aqEcYnsol1Y1NZ7cWta
	sY38ORBoU3uGPZjFeS8fLFQRfanyhIVwtQKbKCQhvvVNLt4J2NiID6qHTHIvGoEp
	88sSysXIs9le8A/F3mPLYIzLR7ZiWtfzbLIhC+BZXHmtd91+ddwUO5floAQYFDiy
	3QkmUlU1gw6uqx9buli0i0wAMaH1yN5bo3zMtdclKiUpjMdEzQi38LKlmh1Vrt/3
	MNY2VHKB0O627n/RPktDr/v+/bbC4pVArr8qfeUYc8nbj3kAT+io88FeAJV+9lGQ
	xbmwMg==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn8hf17yr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 23:06:07 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7dd84a47263so109482137.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 15:06:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797635167; x=1798239967; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4wFnQAtvOZ3sek7Ij4SQb3z83E6DjmC3p9rMdeLNOQY=;
        b=WmefmIL1Kc4FiAjzrxuBi66FqxoIngFw8d1Cy1i5g6EVP1NPGoAJZHqVZciMzkJX7M
         r5jF8cwXItTW/vHh6lGnIQfPF79FPyGOJao9lidjSGMw13PZA59zSv6pkUVrIFJy44CH
         QCY9a/N70npHcU0x6bYwWusUIJAEUWzWX6CdXJI6DIPp4tWfIH2yscBjB1fmoNUfLuoi
         AWHnBb1dZkjmXKv1gLIYTLSUXZRYl/em2vqIqr6Pzhe+3yOUFxtDzmV5gJD7F2jxpMRF
         4dJfdsGqnAH7Nmxr/De9BP7U/rY8phmMle4r6ehnWAHmDmkimHWnk9lvaB0WCLOd+ji5
         MsFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797635167; x=1798239967;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4wFnQAtvOZ3sek7Ij4SQb3z83E6DjmC3p9rMdeLNOQY=;
        b=Stf79nRQ2ITH4VJ7EhxIhSEI14JqUt/ZtZMKAhlGPip7zO/7rom40JJzQhmWumuMtR
         9hMFGkoxpubwmwXz/hI5HpxpzwbTplgmAlUKDUd2QMr7RnGGmEYG7PnHGye43gy8850E
         5iZhbSg8uj+lBCM3H0BJh5Fy0+fUHqu9jaYb5oVfJXL2adX5SxL73k+jfYGdT/bxoa2E
         VAY/ao70Ww9pipK43uy/jukGx9HyN3oJ0tz4tV8NkSp2ZvWxHcZKx4lgYmiUn7qlkszJ
         ydxqUW/wfv5PQ65NhKL29A9uv+0dSvOhsXza2Gx8gln9eXl51115lKPkbNh7tbdApJiJ
         8C9g==
X-Gm-Message-State: AB4q+uE9NTOxgYK9phWC9t/FLvP2XidnmvJNsEdPASNo/LHgDKqo8Tm4
	qzPAqBRNNYQqIe6Gr++Nj0yxtxaJxf2o/U3CWFOGQ5rtdiJe10+YJCR2RzlBIg20xqTJ9bZXAaT
	O3hM/XHW1QMVaa2GQYfam3OQHbi2NWBPMFd7KyvKo1ywtIXMovRF7FqhhKAlfLvw94zpU
X-Gm-Gg: AZFdTZffdxsjlZUn21rq3Jx+a59wqjmgVv0vALelnZ4GVZm1i5IBWbKiwAuCyhhWXld
	XUU8Oyfm8RycIOoZGmP+rM1PbfTY2Qj8bcPq+E3/td00P0KESQopo2SzLjaGiD/Y6dFck0zAbgE
	HnK7aDhsIufP2NrghztSay5019UL4o+XQFTqaFKqJYM/JIU65bVqH/urgO2al/usS5Tv//+WVwC
	QO9ZeEjZWSjV2oQPKDE4aV3Yz1eMIGbk9lzUIjLwoTOAu4k56r+oI+FxJ1cQ0e0HjnWW3OsgQv3
	dod2vs+GdtCrA3nRQyOc6Q8EqUsbjkWf5urrDvlCLTavGK6K9Bz3k0BYttZLwU9KA9Y4viidrLr
	V2k6avcfN+AspWH1/jxKXWbkL6K0BMdJAwArk7DMrFZfAI0zCltJoWPseEzhpV0tq/taLXGM41m
	EvLcCoSD8Zqe8b9BNAKsb6favjxUm8v01+e44wbgckhuhpkyWPL0qVMxVyqmr/y9Wf0zh5sffJ
X-Received: by 2002:a05:6102:f96:b0:7d9:9d68:1bdf with SMTP id ada2fe7eead31-7dd909244c0mr46587137.31.1797635166773;
        Fri, 18 Dec 2026 15:06:06 -0800 (PST)
X-Received: by 2002:a05:6102:f96:b0:7d9:9d68:1bdf with SMTP id ada2fe7eead31-7dd909244c0mr46572137.31.1797635166231;
        Fri, 18 Dec 2026 15:06:06 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.06.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 15:06:03 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:04:52 +0200
Subject: [PATCH v16 08/70] regulator: dt-bindings: add the MSM8996 Kryo CPU
 cluster LDO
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
Message-Id: <20261219-cpr3-gfx-v16-8-1c47a84870e3@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2724;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=t2pl/Oih+k1R0kJeTNxCxcsXs+hrIbBCbqrb8oraRok=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJbwh3Ti2Qy8PhSlIsyIjkP8jRS9mS+h0ZwuR4
 gIYMqnR5qyJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW8IQAKCRCLPIo+Aiko
 1SFNB/9W9SSQ57PGgE8YEa7KA5E6DPpK6d+O9mnBfhwL+JiYLlVEkwL4zqLZfQmhp6WCd+aO+He
 IU13cL/c186W+Dz5E8HCne6R/sl6WZTEWpg0DiTnIcylYBRCuTASOy4gDh3Ls2ZbbR3EGCiRM+u
 tC/PCeBWkYlskrHC1o4zA9qbjv6ksyTvsd5WRkjxAgonNkBD+vpcFyTTcbVZzzZMNiDAzko+/c/
 khnjCjkKt83m8w+g/fv0xPUKxQSlxw582mqXzeDyjxX6CiKdnQap1E+5gKhPtT0S2Uno01zv0Te
 Sy85yAlylXUgUfnc/eWNrWKpzvbzU7Z8/kuw+KNxQ94KtJPi
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=J7Q/fwnS c=1 sm=1 tr=0 ts=6b25bc5f cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=gEfo2CItAAAA:8
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=BCz9g3GI7oi6A5Wp5wsA:9
 a=0bXxn9q0MV6snEgNplNhOjQmxlI=:19 a=QEXdDO2ut3YA:10 a=ODZdjJIeia2B_SHc_B0f:22
 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX6AE51kiE7wJD
 9dVw5O9INIIAASa4HxQ2XVbbgRfUpeK9q550GGGMd1WIJJo3k8RztP9HxUUV7kdP03giRZpIpiX
 kO/1xc6BBmNIJphXVMvWTRFPwH96hnc=
X-Proofpoint-ORIG-GUID: QzOiDuU2Y0zo72LFJiizMEWgA9EwbBwI
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX6bO0LynFewXI
 Rj6ae2IHiMaAYlv8ePuxHxEc5rQJeeMYZLaeB5aK7sIpGPuQyIvQqLgZ4m0yGJGG1rVwAXxPNuM
 jZG6EbsnkkRGcsYS3FljL9JrXU1WW8MhEkwQhVp58QaxtcZxH/asNomHyyXzC9OkO3E610TAHT6
 Qmf2vPYTdcnX54hFRbC0k6bV+BBcmsOs7w9C8LjVYTnqr0Cqgt89146ufVgbJ9+tPtAHVkiN+qy
 LVbIeTCEizU+dAsZPG7Qt08AFwHeago8oovliD0rmqME19OmRKlUu0foNbg1qa3PTzjtliY1eVK
 uLjFVlR2mUQFUJb1eBV1qvE5PiH/axNP9Zo3w3cFS73hf+C2qGvLUOD/2yprpWRWJt59czrEv6F
 +WPl+bPsXMW28H1+mXXQXH3PC6cpwTZAM+tGTbKHt67G2C/rB88AHyVGBpkmUWggYe0QkR/DunD
 2Fvnh8MRf0ByRK+Cnbw==
X-Proofpoint-GUID: QzOiDuU2Y0zo72LFJiizMEWgA9EwbBwI
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 adultscore=0 clxscore=1015
 malwarescore=0 bulkscore=0 lowpriorityscore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180092

Each CPU cluster of MSM8996 can run from an LDO fed by the CPU rail
instead of from the rail itself, which saves power when the other cluster
or the CPU bus fabric holds the shared rail well above what the cluster
needs. Nothing describes these LDOs.

Document them, with bypass meaning the block head switch to the rail.
The CPU CPR moves the clusters between the two, so require bypass to be
allowed.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../bindings/regulator/qcom,msm8996-kryo-ldo.yaml  | 50 ++++++++++++++++++++++
 MAINTAINERS                                        |  1 +
 2 files changed, 51 insertions(+)

diff --git a/Documentation/devicetree/bindings/regulator/qcom,msm8996-kryo-ldo.yaml b/Documentation/devicetree/bindings/regulator/qcom,msm8996-kryo-ldo.yaml
new file mode 100644
index 000000000000..112636df744a
--- /dev/null
+++ b/Documentation/devicetree/bindings/regulator/qcom,msm8996-kryo-ldo.yaml
@@ -0,0 +1,50 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/regulator/qcom,msm8996-kryo-ldo.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm MSM8996 Kryo CPU cluster LDO
+
+maintainers:
+  - Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
+
+description:
+  Each Kryo CPU cluster of MSM8996 is supplied by the CPU rail either through
+  a block head switch (BHS) or through an LDO, which lets a cluster run below
+  the CPU rail voltage another cluster needs. Bypassing the LDO selects the
+  BHS.
+
+allOf:
+  - $ref: regulator.yaml#
+
+properties:
+  compatible:
+    const: qcom,msm8996-kryo-ldo
+
+  reg:
+    maxItems: 1
+
+  vin-supply:
+    description: CPU rail feeding the LDO and the BHS
+
+required:
+  - compatible
+  - reg
+  - regulator-allow-bypass
+  - vin-supply
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    regulator@99a2000 {
+        compatible = "qcom,msm8996-kryo-ldo";
+        reg = <0x099a2000 0x1000>;
+        regulator-name = "pwrcl_ldo";
+        regulator-min-microvolt = <468197>;
+        regulator-max-microvolt = <892467>;
+        regulator-allow-bypass;
+        vin-supply = <&vdd_apcc>;
+    };
+...
diff --git a/MAINTAINERS b/MAINTAINERS
index 08f70fe7acaa..ee5275471994 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -23451,6 +23451,7 @@ L:	linux-pm@vger.kernel.org
 L:	linux-arm-msm@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/power/avs/qcom,cpr.yaml
+F:	Documentation/devicetree/bindings/regulator/qcom,msm8996-kryo-ldo.yaml
 F:	drivers/pmdomain/qcom/cpr.c
 
 QUALCOMM CPUCP MAILBOX DRIVER

-- 
2.47.3

