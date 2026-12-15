Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341583;
	b=kzGOUFmEzuGdBvMEfVOf0PQNghwDjELGVtj9caDrm/Ebg6DlgVzrMwEpbCgveolKL3B+
	 ccPbfXsir6EDcC5Z5Ccksr24OsIgDZ2g0pQIyoVOZSsW4PSSFx2DA+mJaIMqeTh6VeAKk
	 GftVS+MB/HB1eUgMg9DTFeQrcnllpqc7gDu2oV9GcIy+l8k5ULAz8epAe44QVOnqubOik
	 LioxIr58uJiLeyopEOOo9oCOBoD0y0e0Gaa9qTg2I/C1HDEfPUU71MFam4GfH2HKQI7Os
	 wSWjB2XjCBcucTqyudF53ogwcQg2W8GCS7DD7FQYNgJSvXBcR7b8T/HWYZYRX8SQ+/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341583;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=dj03p6FRVwyt7qTBBM1axFcl2JWZCthirpRyok1kMTw=;
	b=OfU/r8Nvm/4Z1HWSF1bq4ev+6M7gvADYsG3d0tx1mUfCGj9zdTq7ubtJhh14+4QNJyP3
	 TvEnViXfNhEwQOGY8UD0F0WhrA+3m3u7upZVFshOZB3N+sT9uiU8U2yK3aYpZw1VkVs/N
	 6stqjC1Ncmxyr7S/oFdYKdX8g47P+UlpGQEEs7W/Fhbeh4ZIiMbIf4KF8I9cOoIIaj3Ya
	 PMgU99CkuV8e+A6NfuBcm5eJc+cCLbzXlm44CXws3QyPba7qNsfFst9uZaE/D+QSWEc1I
	 0T9Wyb3TtQ0nTmgY3/13umfUFsSL73XGQK/5t04n3ELY86xQIUy1zp4imLgV8Ny1SBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cx4RlrOG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cKwP0eTu;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26EDB606A326
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 13:33:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26EDB606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cx4RlrOG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cKwP0eTu
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1ote469209
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 13:33:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	dj03p6FRVwyt7qTBBM1axFcl2JWZCthirpRyok1kMTw=; b=cx4RlrOGZpRStIjB
	qmpSdx2M7d6hcgDvv8j2gX4zXsiKc3fntgO2keNb+dIFfUoEgiCbvvSI5D4BCBoq
	7PZC4b8tMJYqrlw29xpx7fw2WPkXqrkVqWqya8mNKc2uJT2/C27lLN42J8ZQhN5r
	9Qx/gaULZtv5PJhrLXd+wSMm8zGKK2vSSUzX+KCqIrhxu2AFUatjSc1/jP7rf3ih
	2IN5F4udSqeV/sCjbhX4OyyN186z9X0sFkydTtDOLA7fdG7UAZZGwzDJayKLvjeo
	WpSoqCv4YKPO8vf4uYcvc0trYMLgikHXhKAXCOJFL7plfUcu6ca8cb+z5blqgvcT
	rH1hMg==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk1bgskp4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 13:33:00 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8b60129a46eso812941b3a.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 05:33:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797341580; x=1797946380; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dj03p6FRVwyt7qTBBM1axFcl2JWZCthirpRyok1kMTw=;
        b=cKwP0eTuYfhsv3m2fPi0SlN8kDb1UMR1zv0vDIvcjjEocVkZp/lxsV8HKDMGOrlS5C
         Ff6nqH5SXdcOT2/d2rMqyb/PryUtztIWCJjN+iVrTF4picbooh/yl+GE1bMine/Q5beT
         eHNBLZH9yEk8PzCEFChPUZ7CzMOGkiHu8fuSqOo6ul0YPTSMHnYpai50wJQRWYY4B8Q0
         54oa5q78HX4YbXx/6EtWUl6S9Y1cu8bRYLRqoN05QMv//abB9+P1BN2K5yqD+0agM3Wm
         n0K8Sl/VoREXwX22XLJhZAOmV2aIrRfr2xvQpo9v3JQrZsbDzevPkN/9SwTHLxG5KOEl
         r+Kg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797341580; x=1797946380;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dj03p6FRVwyt7qTBBM1axFcl2JWZCthirpRyok1kMTw=;
        b=ZBWXUpWQAzswVwRocWeGb/9UqhDdFa/dEybviQ2l2kODSnlADQN9K2mYFiqBtfCsWm
         cHoEocOYdIHt0gO8iaw5FAYsHGEbD4ikcOeyqSJInTXxachKxfNk6wTz8AMGj+1c4YPc
         glao7TTlhrKKb7up7Ftu7Chbix+kFU9/RCiRerZ7OO863mkX9yNpkkM16dRRWAwRfqrd
         S6GzZQiAqOA9KUfKS5AERPlSJLfyssMnNPpd0ZSdV3ziq+zmlxeV5srPtNwkH6NjymnT
         tnr/q54vmy80DZ7OHtAtfQq5jZ3kmzgoV1drDRAe5+qyjZ7EcOb7z31/kCaOWbDhx7MO
         +xsw==
X-Gm-Message-State: AB4q+uE+xOJb+LLqwC9mchlLzwiAHXRJNNwSmIcgmDwZS70zYkhbM0ok
	Dd0k1WiLV+GL/lEDKUdFjQ6wrq+UwHVA8KTRs7k3RbV/xBxhHYlCL3KzZlGN1lUG+JGlXLSt82o
	zGHeag+8djpFdJz9eBGidkaWzYORuuWGR+EbaQyXMXmYZN+ZeDMI9K/MdVr6m7cGjpWRL
X-Gm-Gg: AZFdTZczVYM5Fu/R6NkY0hm13NkljLDKb5BFqCMhVVnyEOGLAEJDE9gx5iNDLBfOqhm
	riVFyQszsoH8Y7x8sGDcpkZJ2lRD9JmEr8lfKohml+fcNeGYiY9ZHmnUDFU2PHewkoZnMIvYDHb
	3tDFZ76hyyp2iTWnJj4jC5dmvvPgWKW0oSumMAWrJzYWXMyamjZl6szddLrIebjk0s322PM5O+Z
	3YClc5tsIMlzkqca75YIsyt7KDgl3vsDrxqSfc6fCg5H6LFgLTkLwOpNIpMYQ2iO6Kv1pA/NyTc
	tLJnlScPFtAKflDUKBZfaNxd0l66aNgp1iM4RerHsNpDv8v3r9++QEQA0KVfgGmk2H1YY9k2I3h
	3tIMYIX2D5Gbks4c1w2B5VaFi2pCJFI3svwSJqupNwlu4piy7/cbIj0epBuFGXz7qthVhSOD6+g
	==
X-Received: by 2002:a05:6a00:194a:b0:8e9:301c:89d9 with SMTP id d2e1a72fcca58-8e9eb095525mr8560939b3a.39.1797341579991;
        Tue, 15 Dec 2026 05:32:59 -0800 (PST)
X-Received: by 2002:a05:6a00:194a:b0:8e9:301c:89d9 with SMTP id d2e1a72fcca58-8e9eb095525mr8560896b3a.39.1797341579524;
        Tue, 15 Dec 2026 05:32:59 -0800 (PST)
Received: from hu-akhilpo-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79703697sm2297559b3a.13.2026.12.15.05.32.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:32:59 -0800 (PST)
From: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 19:00:28 +0530
Subject: [PATCH v2 03/17] drm/msm/a8xx: Fix crash with devcoredump on Hawi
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
Message-Id: <20261215-hawi-gpu-v2-3-25da554ab8bb@oss.qualcomm.com>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
In-Reply-To: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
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
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Dongfang Zhao <dongfang.zhao@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797341542; l=1661;
 i=akhilpo@oss.qualcomm.com; s=20240726; h=from:subject:message-id;
 bh=0KnOzxyV3hp7pW/VoaVlw6UxjL0LKM5ezS467rbqUnw=;
 b=WUgzOQCnyUGswv856k7+mOb8q2OsQxRwoNohEnxPmRHo8n0Bws6IFhwTy0vJh4ypBQ4nFoFEp
 lxB0iSHwclmDzDd+4aOJ9hVHgz+vyg2lZKvdDPR3EhMDuGcZqiU8+46
X-Developer-Key: i=akhilpo@oss.qualcomm.com; a=ed25519;
 pk=lmVtttSHmAUYFnJsQHX80IIRmYmXA4+CzpGcWOOsfKA=
X-Proofpoint-GUID: iF3jvJk9A6IfbiOQSh0GDiU9luQTIyGz
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX1ExLdnxQbyA3
 LOrHf4xWkxn7ueUFSXm1ofyKHRAXIqLNaN9QI8znN2av60HPEHknEgTeZw9i0j5ZqbponlM0oxs
 puUAIS40zKZ0jBVKJ7CgbOwapd7p2mc=
X-Authority-Analysis: v=2.4 cv=X7XHu2Te c=1 sm=1 tr=0 ts=6b21418d cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=0GhTsVecXL8KZFilkXkA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfXyW5bgKPa4A5F
 jyY+TUfUEzWNlMmmJbip8ILFlT2Uk/cNcbUGkcf6yaeRPLH93xt+QMu1jRl8jM7QzgR0kjOajzb
 v1RRJSRieGBh3HQrzOInb4RKO8FsUVUaR/sX1k1xqTiNMTYes40mvwrSmP1aOhZ0nHj4IU5+u8c
 u+KxT/9/iIagc4cCYqTYAYJBPyST/iOfQX8aoBSrI9bpjWHi3r9Sr2W/RwixsfIfJiPGs0Lt2an
 BlfU5/Fu98BAXDZvYNnpYfaql6YPzNwU2f9Vp0FfIR1mf6lxD64TnTU+d09U+Tiob/yQ45oGUpc
 trrSgmplclXVl9ClYRYd2HyjbYUcyaOCak7W1joXMxgU9jcVqUrQ/gNPyL0k/SiuzJqj8h17y9Y
 QQPe6HihQbB89nCphbHTfF6ZZG7HsTCsKK+0rZbCZSlNNnyvAVQEow5LqJDYPS+omhUQqnjnfb8
 5DBg9rg5wfU1vDy/e/g==
X-Proofpoint-ORIG-GUID: iF3jvJk9A6IfbiOQSh0GDiU9luQTIyGz
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 adultscore=0 bulkscore=0 impostorscore=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150053

On Hawi, devcoredump capture reads GMU CX registers 0x20415 and
0x20416 (byte addresses 0x3d81054 and 0x3d81058). These registers
are inaccessible to the kernel, so the reads cause a synchronous
external abort.

Remove this range from hawi_gmucx_registers and update its register
count to avoid the faulting reads during capture.

Fixes: f3816c62a065 ("drm/msm/a8xx: Import generated headers")
Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/adreno/catalog/adreno_hawi.h | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/msm/adreno/catalog/adreno_hawi.h b/drivers/gpu/drm/msm/adreno/catalog/adreno_hawi.h
index c701b74173ba..706b6a55ab24 100644
--- a/drivers/gpu/drm/msm/adreno/catalog/adreno_hawi.h
+++ b/drivers/gpu/drm/msm/adreno/catalog/adreno_hawi.h
@@ -498,7 +498,7 @@ static_assert(IS_ALIGNED(sizeof(hawi_gmuao_registers), 8));
  * Block   : ['GMUCX', 'GMUCX_RAM']
  * REGION  : UNSLICE
  * Pipeline: PIPE_NONE
- * pairs   : 146 (Regs:747)
+ * pairs   : 145 (Regs:745)
  */
 static const u32 hawi_gmucx_registers[] = {
 	 0x1f400, 0x1f40b, 0x1f40f, 0x1f411, 0x1f500, 0x1f500, 0x1f507, 0x1f507,
@@ -537,7 +537,7 @@ static const u32 hawi_gmucx_registers[] = {
 	 0x20304, 0x20305, 0x20308, 0x2030c, 0x20310, 0x20314, 0x20318, 0x2031a,
 	 0x20320, 0x20322, 0x20324, 0x20326, 0x20328, 0x2032a, 0x2032c, 0x2032e,
 	 0x20330, 0x20333, 0x20338, 0x20338, 0x20340, 0x2034f, 0x20378, 0x2037d,
-	 0x20380, 0x20385, 0x20415, 0x20416,
+	 0x20380, 0x20385,
 	 UINT_MAX, UINT_MAX,
 };
 static_assert(IS_ALIGNED(sizeof(hawi_gmucx_registers), 8));

-- 
2.55.0

