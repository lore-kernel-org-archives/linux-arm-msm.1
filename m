Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797608602;
	b=uXyt3odMSoWGBXUoptU53h55wbtRTlIVEbCqy02BFt8DgI8Jau94lOh+MF3de4MZXE85
	 ixm5Obslzg07RJxCMKsDVWnipBOvimtR2Kc6Mh/1ioUnU5ob3AOneSsASiKd7unq/IgYM
	 mIW1vtAukxiEUsQihzBjpv3JuJIQfevITrGJFwgz5OY/l12zl3jHP08jsh9QxqJoJvm8T
	 zMJ99GdUwRU6sDFpvCXVkfBiCQLDXFtbAUF0L1oX3ujX0Aidb3IQ3g971nc54lOFrNuCJ
	 9YM5B/rH82kqOKABIUX5oyOtLMwLjYVWQ9mUQztZCfUyKTCGNBPOtZggKXJtFj+X9Bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797608602;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Dp7ObHWFcHL+ErvIpdjR1aDPlbalR6IyTBww4V+Sbhk=;
	b=l9oulgCOHUDLiBVJzNp9rDqMoPk9z+N9MnQAfsO3oqfkbT5uHPWKsMT1D5K7jDjiTUYD
	 siVuLl2DDpJu8PDBqOeMVtHQrWLxG7xNKPCLGztxFQuG8Rkns93HdvVYNaCn9t33/Yr/m
	 d9oarQmwuOVWGccrL8Z9qwwshu0osO9+7cUPoSsQhfzx2WqEROyJa/jUdccrdC2E8lcZa
	 drLIWIt5XSwjmTARDb7Dvq8dxzKKt94UHJqSY0q3R84GmkzSUxDW0gEFtxh6zxuvWbsr0
	 dmEYoAR0KZCVCVT5MNkzJw3AAgxlStcYCF0s1lGEcCjiReZ6kUgkyx51oqwyqOvzqaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WSLLDZ4r;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ds6fT+wS;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE24D606A32E
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 15:43:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE24D606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WSLLDZ4r;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ds6fT+wS
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIEblfS4129481
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 15:43:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Dp7ObHWFcHL+ErvIpdjR1aDPlbalR6IyTBww4V+Sbhk=; b=WSLLDZ4rXJV74ZUc
	H/6W9RhyJBNLRnju8RX348bTcdqBY8uMFW6rQPPZKkdVjg2yruconlPVSeOgHdNM
	0NaStavIbxImot+v69y4LJS0VjiIsDOtQhczGbaD81x/IKn6i8CJU7SnVC//IjTP
	xk9zUOhBySgMJvGztRuD5fq9FjUfjiAvwi1O8ZqmIUV1UrmMARbsV3So386v40q6
	qRY78l6c8qXUIAmyIdLXlcQAcRsV+nOT7fnbfbTcsHf89XM1RAfBYWjSLAP+yMc8
	hTTUeydy9AfoSiG2nHkrkPOV5YvWrthwrF05jgm6zwvojjN4jHST3Uzbq05Hyo0a
	W4sJOw==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyeaa5jd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 15:43:20 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e4825e0729so2475885b3a.3
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 07:43:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797608600; x=1798213400; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Dp7ObHWFcHL+ErvIpdjR1aDPlbalR6IyTBww4V+Sbhk=;
        b=ds6fT+wSuLhIRQ1OqhF5seQpkBGvHJ7a9tG79HKwit1OH2LUN2DbATI8omF2B10Zh2
         U3/EwkHQoRC08yD0HtIECkEbwMFWze47pQY1WTIUgHUeZAjCqSphF5GHRL4mQfgBjGFf
         +PsSduXqi1nRtBN7AN65QutxSKb9zRTMUTYhFuKtlpwguaN3jUVGwgRUGc+yL/bPhcLQ
         L4XwEzRLEhPeXhpORCsDEBOlzAz9Ol7DOIxLEVcEl69vBm9hFwydbpMtKSVWHOmGgMHG
         EuUBB84QbPYoMk+rluNOipzEAHvvye8AkVOp0JR96zB1SyHh7VlgWTo+GyKnIX9YHndO
         1MDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797608600; x=1798213400;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Dp7ObHWFcHL+ErvIpdjR1aDPlbalR6IyTBww4V+Sbhk=;
        b=AcY3R2Gb9SamsEJh76zcN26nSQ5t7NKB3KUyVYrekUUfDomj3LJ8mWPLpkN/X/i/7Q
         5AC19DFu21tuoRoef9I2vymLdCZMSZhMmqd5kjgZ0YBJSwWEb95AN963YvoIXUyxLSlQ
         5pqek86IeGfr6ZNQKU3z+MJQ14BEbUxHK6LHWVcA/Lq9urXZ2qNIhmkufe9bHpQ96IwO
         5SxJiYuB5NZ+oVsOXJadYtUnR4eVXbtepYIfolajwgGDlurvJpOgH+tcIv/OUPw3tNw9
         /T2JyZltzbty1AxkC98FE1r7WISOMOgo1t++Q4BlxccD8n+eVZRUCxMvAR6ldqdopMYU
         9gkw==
X-Forwarded-Encrypted: i=1; AL+hErEggx69fFi5A/OQZWumQYaDRGIoff7WGgvQP81V7yVnVOrtvdefxCqOOsN6RzyDD/gCG/O8NHZb2LF2XwAs@vger.kernel.org
X-Gm-Message-State: AB4q+uFn0Iw8CXSioL6g+52HT4Tn3bBq3682DlMRjp2Fnw+LnJ3Ypfe2
	KyurGVhOGocKJxpa/jCvnEmh22cw4eL13MCEqsqK2ZE00ni9wue4VLfmYOpZfVqtIgipK0t++jz
	0ptmZMj5+I7M/EiCK2DI9oSJblraYVtYe6Yaq6EVR6b5ecnS7UsDDYkfvGedIF7UFuTpc
X-Gm-Gg: AZFdTZfA5qTMm6N7TnyEvpvWLYt8InfdD3xobDPZ6FDLonpFovJStYkR6TKRhYqwhYl
	0OPX/eCRz5BQms+hxeNNwz7op1vfz7T6hmCveYgaEh9wVXheuzvmcMNt2p4wtR4EGHl6Xi9BL2I
	Ki6pYjszytJfqVCv5PSKR2+KlBLwMpXDC5hmQ5PmtrQsbDLgKmWoTm278Dqc7ZMzauycrHrdsv6
	fTzyaVRV+eWP6EySb4Hc7h0qGO7XXRlUfx1RptWPwE0ZrdSmBXxusHOSasTx98oAxVogcIw9W3r
	l82ctKKe7E1H9pu/HhVge2tEOXqzE2vTk+pX12kkXqgm/pqbLWcFgoR0l9X7n42Qvhm2KYLTLuy
	a+pI7P9tiExifR4v9fvwM9J/I5GBFT9aBCx5OfJJOlgCUAOtUkNseDPUYaAvf9lddr5uP2DLyCj
	IEwPaFII7HHVmknjD/gA==
X-Received: by 2002:a05:6a00:6c9f:b0:8f2:280c:6b6e with SMTP id d2e1a72fcca58-8f22c5f24c4mr2541287b3a.57.1797608600128;
        Fri, 18 Dec 2026 07:43:20 -0800 (PST)
X-Received: by 2002:a05:6a00:6c9f:b0:8f2:280c:6b6e with SMTP id d2e1a72fcca58-8f22c5f24c4mr2541246b3a.57.1797608599576;
        Fri, 18 Dec 2026 07:43:19 -0800 (PST)
Received: from hu-msarkar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7608c0b2sm11012414b3a.4.2026.12.18.07.43.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:43:19 -0800 (PST)
From: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 21:13:01 +0530
Subject: [PATCH v5 2/3] dt-bindings: PCI: qcom,pcie-sa8255p: Add compatible
 for SA8797P PCIe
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
Message-Id: <20261218-nord-pcie-fw-dt-v5-2-972d331ef5c5@oss.qualcomm.com>
References: <20261218-nord-pcie-fw-dt-v5-0-972d331ef5c5@oss.qualcomm.com>
In-Reply-To: <20261218-nord-pcie-fw-dt-v5-0-972d331ef5c5@oss.qualcomm.com>
To: Manivannan Sadhasivam <mani@kernel.org>,
        Bjorn Helgaas <bhelgaas@google.com>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: linux-pci@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org,
        Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>,
        Rama Krishna <rama.krishna@oss.qualcomm.com>,
        Nitesh Gupta <nitesh.gupta@oss.qualcomm.com>,
        Ayiluri Naga Rashmi <ayiluri.rashmi@oss.qualcomm.com>,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Shazad Hussain <shazad.hussain@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797608583; l=1589;
 i=mrinmay.sarkar@oss.qualcomm.com; s=20250423; h=from:subject:message-id;
 bh=ojbo+iW4XyJp1oKU3lwonANWtWccVSnelPtNy7DTLm8=;
 b=/fO+NZvtjoUX/2QGVovBbaJbqB7mwdTosxecGgArNuzomQYznqjmsqJGeJkIOGmtOgH++02FL
 mBBWh39zQSZAbNKY1t1YiKHgFQISuzlVomK6+gOnHd0erbtza/l6z6u
X-Developer-Key: i=mrinmay.sarkar@oss.qualcomm.com; a=ed25519;
 pk=5D8s0BEkJAotPyAnJ6/qmJBFhCjti/zUi2OMYoferv4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA2MiBTYWx0ZWRfX+961XVuPLrGr
 +Bci8ALRq7BfYgaUV9C6fiL5RKF8EaZbcdElmJPJ7hgH6wFKfcBXvnm5wmtYP5D/RJ6XtySwfmL
 kLOdPq0Q7QoaKAKxmCyYw9q6Bqn5TTu4OVAr+qSa9YADQF6QWGSqTNtp/oedCf6tA33BD474ziX
 I7BsdzBrLWKLA6q7wAqUfXO5pmIJnrVsrCTNCRGuPw9AgSEIRaDbtxeJScXkaVNP2kGLeaZjYWO
 YX7XxqcpFKRhXUXajNVE0MnG6CQPp1dvoFXFnXkX05nIMvIfgJi7wUXtlS4bmWSINkavwVjOIxm
 AMZeS47icJJOJDC72DV/9E6wKfvuMOOcAFWVI/6UGYbw6wyF6fk1Sy19tKsDFN9pVFnBvv+l3eW
 6WukPoB7k3VxSLiPRtbU7j5wFLQfX7OTd5JktMMNH+w1XzJQkA8EowMT40p+VmoO++y4qlkaUOQ
 kEog9IHRWJxm5SjsU1Q==
X-Authority-Analysis: v=2.4 cv=TrVzFzXh c=1 sm=1 tr=0 ts=6b255498 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=Zj0FbP3PS4Sgrxg8IU8A:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-ORIG-GUID: 3sz-xR7n-roHJq_VBkliGYdLsPM_ZEqa
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA2MiBTYWx0ZWRfXzs6gW9HYjYIJ
 EGgKUYXSLOmY+WuaKrybDDoDAKG+J1SufS/kd+YO310EQHNa325LrJErvV5463N4EsRzZxDw2c8
 ni25K5HBs483Zqx+EsWNLFAKuBt3GAg=
X-Proofpoint-GUID: 3sz-xR7n-roHJq_VBkliGYdLsPM_ZEqa
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 clxscore=1015 bulkscore=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180062

SA8797P is the automotive variant of the Nord SoC. Its PCIe root
complex is compatible with the SA8255P PCIe controller, so add
"qcom,pcie-sa8797p" with "qcom,pcie-sa8255p" as a fallback compatible
and reuse the existing binding.

Allow up to three "ranges" entries to accommodate configurations that
expose an I/O window in addition to the non-prefetchable and
prefetchable memory windows.

Signed-off-by: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml b/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml
index fb99741a1e88..36209aaedd31 100644
--- a/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml
+++ b/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml
@@ -16,7 +16,12 @@ description:
 
 properties:
   compatible:
-    const: qcom,pcie-sa8255p
+    oneOf:
+      - const: qcom,pcie-sa8255p
+      - items:
+          - enum:
+              - qcom,pcie-sa8797p
+          - const: qcom,pcie-sa8255p
 
   reg:
     description:
@@ -30,9 +35,9 @@ properties:
     description:
       As described in IEEE Std 1275-1994, but must provide at least a
       definition of non-prefetchable memory. One or both of prefetchable Memory
-      may also be provided.
+      and IO Space may also be provided.
     minItems: 1
-    maxItems: 2
+    maxItems: 3
 
   interrupts:
     minItems: 8

-- 
2.43.0

