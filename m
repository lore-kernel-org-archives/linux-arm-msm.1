Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796116703;
	b=3LDnMflMt56fxBw0dyv5CQPp0hkxJRG8thBBKnlWdSdyCE7IB+tDK6/YxLDUue0xpmbT
	 F7gzfi8+mCprW5W9wkRyBTG9qiVa8IHHWhXZqxRc6SCL0quf3Ifr/I2EjI0rZ5rkv7Q86
	 572D2M7hn5YtEodtL0QlWUkxFCXeAlhaQQpq4tUG0lNsgRDwQpyhS2NEDqiZVwhPie8Hj
	 feni3MfvHby8OptKogrwZd+tCS/G+Hr0eEROoQRjHI6+MXD5dGOH7PkLb0sQ1Mcpl5H04
	 YDedMYDpptI50a0j731A0ZvjuGd3DPZ8Ij/auux9ePqX8pj9gQCbW9t39GmeTyXuPtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796116703;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Vvs5ARioV1PkTy6O2yJfqj8uloW7COq3devt+e43r3E=;
	b=I0yDGkg/pgSFqoC0cID5Xp7CTpai2d3tK4sOpkyF1ropXEikffJSrw/XbD4jNYuNHPcY
	 USMhePylFpeJz/wZnTcD/2Oz36nE9eUrDCnPjk5mxm98WI/7CPShbuAmum9p1j8V4jkSf
	 HAnpnzmcwURG8/ykF2xHBPWtGhn6fTpJb+bP5b2u48QzARnRbcsQ0tFIAD8YSrtYK1mI+
	 eNkgyLqdxDo/8xuWNDxLvn55O4TYA6GTIPK+WmM8wXtGppAulu5ElxiUItUFG3ujHI8sr
	 zHHE3u8vRmaU2ThuR9GATq9FGHXE6w0Rp0R8NEunoUUbK46baLNYtEeravZboRBKSew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IjyXsn0G;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Lxj4SsoV;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0321606A69F
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 09:18:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0321606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IjyXsn0G;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Lxj4SsoV
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B16mjEr469130
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 09:18:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=Vvs5ARioV1P
	kTy6O2yJfqj8uloW7COq3devt+e43r3E=; b=IjyXsn0GE6hQOhXBuaolf/25NdN
	gvLJXaTn2tb/z66cgRFNjPZWawdupb9zF4m/7BGCgx74fm9CaFpSiTK7LEp2MbLP
	8IoaPZGtsr7DVjx6v85tFC3n+ZBcLK7iP+ldlImpz9grKMlrU1mM8AZCQGAL9PKe
	xBLYdYqdwlLXZ5Eb5djns3eiMLfQdswyYzu3gvwcnmS/vOGmb1AhAiy4Xy5FFIg+
	Jz+2RUbJQ/GVxgLy4KD44CuoKhLIjTPwLoAUbx3DlDqpiob6HMNPzMnQPapmo9n/
	w2K3RGF6xr+XW9Q4+hwKNzPp9MAH8m31kZnLydCp5p6UzD0kKO3RzfaFSzg==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9sa20m21-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 09:18:21 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8aa185840bdso8530772b3a.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 01:18:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796116701; x=1796721501; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Vvs5ARioV1PkTy6O2yJfqj8uloW7COq3devt+e43r3E=;
        b=Lxj4SsoVdfJhel0hJmPlh1FxYSV34upbwA+D2XhaW8o9Z/8St7bgQ3XNwPVMSjPSvu
         p7vUoh0hpJD+4SrPG/xY+2k+aVjeiXPzMe/PLkH97soS57EMtxFRt7FguB/UWC9mof4X
         JONOzkmkgWz4TPEMT100tahI0lMbBB8vRqRmkU06BmYoLw0Q3pZOUzu7G8pueVGxV6qb
         /CwaaERz12Tj9l3HRT2vTt1WIFLKVrfssrWYfxZHMdu60RFtEebGX66JmtkGQSS0s9Jq
         fZHCCG3uI76fzbJMjZn4WZdGh5Ovxgbec9YDsYlxaVB/yIJGddpiOX3ot8N2x5NQxsgL
         IKTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796116701; x=1796721501;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Vvs5ARioV1PkTy6O2yJfqj8uloW7COq3devt+e43r3E=;
        b=ium4QOUrtd1ErGwDIDjlN5Maah8+8l7eK5K+06jcy3VCFShyrhIsq/cbzFg07P/QTl
         kUzExM4K3QmQXzDu8sGzGGQ7+bHwbu+t0VvqyBJCMOZrIUzNXnMuSsmxgSKzzoqHHN5u
         rVQlV7ieNSMlQVjktzLotZkHmyRFRLrwEX2/oLBBAwOIddanIYRsdfYgrn3L9kHy7X6l
         hzV10DP4rvmtmC9t6g3n3+O4CuvppuFYC8c974hHFvnB+g+ZzjEpynDbnDE0tMfJCQ96
         GW0pQwz4zUsQ1XQ1OQ1marp10wdO7IAJEHzJkOxCjhqLU3jvKASdEceJSBU6XoJIn7hY
         z6Tw==
X-Forwarded-Encrypted: i=1; AL+hErFxVUA1h6i6QpI82hPup2xi8gZU/2qiIAYveIu95N2KtXa+iVDeUeVfslDZTPThtTPmK+nkGTBwlh+p4Wji@vger.kernel.org
X-Gm-Message-State: APuU4Z/hcAu1FUfEQlb7MOJwQrxhFvF5eOW2iq1tp6JTxtvByjgdAy1O
	y22E1mbhDcF9kM+HePjkiLLJo30kzcQe0r7YC3L+TL6uud14SObbbBkrt5FfMb4oLUKDMaPscjb
	gr/bPmt2aeeW/dwK+SxWNUTZabycHqOexC4RGsyUpsKZ+Og2BLXPOF8r9jw/ZhAOGV+Ci
X-Gm-Gg: AZFdTZfpzFEZN3IbR5YKQd5Qop6ssJbI1WSUJAHfe8vu5GDnP6Gzr0Q7hD22F5yuf8+
	IP49CgSOZYhv2qbce/lmhJ3ZJzMcsVmjpILkThjrRdxr5RdMNBCL+lXQ060/flNTuU7cGLqsg/a
	R4gX8c52YoVEgg8gwnk5vQHPWbKZgGaio3l/yux14wV6MgM2xRSfixm4lBzDmtRN62Sqd/snUbY
	0In+PHheG3iZBIwkMwNed2jXtwO2+OtnH4R+7BoQ7K9Zcu38PodVumTLD6ftFcpy0aIxDFbTdzv
	R3LEMskOjmDBcC0B+n59UNmRxmj/6f/mGR9xyTUSx8shE4Jf26OZAt2XQD3T1ja3zidFZscdGjj
	A6Ztr060dsrcunojAqySZvUEBqpku0LUhj0dBz7BRMaIO0PJ1YvjTSsSmnyDfYYwXMtuA0aCNhw
	MDhROF2l0WUGe7g4Fhvf17DG4e9NHcPr/t
X-Received: by 2002:a05:6a00:2d8e:b0:869:9298:ba59 with SMTP id d2e1a72fcca58-8c876741225mr38738258b3a.0.1796116700536;
        Tue, 01 Dec 2026 01:18:20 -0800 (PST)
X-Received: by 2002:a05:6a00:2d8e:b0:869:9298:ba59 with SMTP id d2e1a72fcca58-8c876741225mr38738230b3a.0.1796116700090;
        Tue, 01 Dec 2026 01:18:20 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87285c05fsm19583190b3a.17.2026.12.01.01.18.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:18:19 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Anandu Krishnan E <anandu.e@oss.qualcomm.com>,
        Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH RFC 3/3] arm64: dts: qcom: nord-ride-embedded: Enable ADSP1/2 remoteproc
Date: Tue,  1 Dec 2026 17:17:27 +0800
Message-ID: <20261201091727.415871-4-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201091727.415871-1-shengchao.guo@oss.qualcomm.com>
References: <20261201091727.415871-1-shengchao.guo@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=A8/5rKWG c=1 sm=1 tr=0 ts=6b0e90dd cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=eVStAJjhTAOgR7liDhwA:9 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-GUID: bMopnvCYrRNe1shttr-nv_0LhaKFN7Fa
X-Proofpoint-ORIG-GUID: bMopnvCYrRNe1shttr-nv_0LhaKFN7Fa
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAzNiBTYWx0ZWRfX8kAaecO5mUQ7
 G/MaFAE7/uGFdGSFeJa5WeY+rHYf6on6oK9YuEKMOxJN/oVCRZbkeUn+n0FGbI1+Q1b/fGK2cej
 jyitt/LwMMqCWTMb0JrtUcrKXDcNt6Q=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAzNiBTYWx0ZWRfX5kmPkKrPrlO4
 2Wbyq4B4yECUbGune9/+HiKLzMlxU9PMMJhEoLVKrFePWauBEVbFBdS3aTzWd3JJsbkeS+3J2AW
 /fByL6O7jYQClUTO2GgRPWjYtY/3OjBUioPbqmvFspWvzZOq+FLPHC+5kojxCF/NIgLxUubolQR
 xZP3mNf4ZUk5sCh8rVPVHQabb8glKYiERsF6hZO9EDcGQkqxpcRkWjM4EtkLI6EXmfTcxUbAY/N
 fd8Cssod2ZvPq+VQMZhSDFh06xBEtft0hChD/qutQFUUxbpRLeaKD3obh89haEWsZUnexCrMMJU
 Lf84T+OYgqf1tTkUHLgRRi0PnemARuDBAt2qH6Cz6iXf5lwPWbU9KrvwusDbsejqhu8PQ7jA8AA
 LQxpNlEfZ5e9NPFBYP6HXJVYkBJ/LuXFqj0OvW7kAZ4k171KuQ3dAvgtpVnZASr/zYvry+eHNUS
 +vjPRJ/JFMM8+43/fuA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 priorityscore=1501 bulkscore=0 spamscore=0
 malwarescore=0 clxscore=1015 adultscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010036

Enable ADSP1 and ADSP2 remoteproc on the Nord Ride Embedded board.

Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/nord-ride-embedded.dts | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/nord-ride-embedded.dts b/arch/arm64/boot/dts/qcom/nord-ride-embedded.dts
index 3f764069bf1b..96f87fb57956 100644
--- a/arch/arm64/boot/dts/qcom/nord-ride-embedded.dts
+++ b/arch/arm64/boot/dts/qcom/nord-ride-embedded.dts
@@ -553,6 +553,20 @@ &remoteproc_adsp {
 	status = "okay";
 };
 
+&remoteproc_adsp1 {
+	firmware-name = "qcom/nord/adsp1.mbn",
+			"qcom/nord/adsp1_dtb.mbn";
+
+	status = "okay";
+};
+
+&remoteproc_adsp2 {
+	firmware-name = "qcom/nord/adsp2.mbn",
+			"qcom/nord/adsp2_dtb.mbn";
+
+	status = "okay";
+};
+
 &remoteproc_cdsp0 {
 	firmware-name = "qcom/nord/cdsp.mbn",
 			"qcom/nord/cdsp_dtb.mbn";
-- 
2.43.0

