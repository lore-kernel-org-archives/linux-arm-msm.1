Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798535774;
	b=BDKrQYh2wPn3vl2fLIe5Fu8kj81wKYpiB6spx7O1PSEjepgQN7ipGbIp69JARESaXJB6
	 StHZPHHvYKKpbE/QuexbO2bGRyuPenO97/qFtlW/8KR94H3em+1NDhSLGviOzM0e0F/3j
	 Fn+3LBkIfzvNNxqV/T3Zco8OT0W+j3kJOt2269jjccPIKrD0KteKgwox7H3bGgqi9zr51
	 snfOJMqqFSFIicENiXoX8kS99lVpAmvzFKYRgKSczaUER0L1d14OCiOD18qIZDcQg7FCb
	 nxc9bOQcpR+A54TMSu9Z7NLVPSZ0ETfIU4nfhY36ZjCgiXs29VCoLwDXFxhG6FFAyFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798535774;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=v5yhnp7T8vTVwBxgpVeATe3F0uaSqzPqc6mDlS97Uiw=;
	b=UHsR9okqlejIbLLNp0WsroGvCD1UWcVFCz3tuMw7/Mdl+BBOhjCQAQN7i4llKO+5TRmT
	 Ck8ZcgjXIqkZkr/jnf3a8BVaMpdPziLiEY4Ekc3MzpYIK92sAElmaGoWCSMYgdQJ7rdHg
	 Ts3CQsDP25ljQYYQCY8znZl/Y8vJnH4Kr4T+phC7UvXEILlgQZXQ75rf/modDopHk1soo
	 JLNUhwW5OhOwTw4GPmvK0SU7yfMdZ585quYfKe3XoogA0xrJsBYl0yvGLAkr3aBk/KkDd
	 EmxIjz9YLMy5WOtne3+bdhUaxIbcJsqoAQfvnhzmeYTkR6245+78qlZFv9rAw2MGxAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XsdERcM+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Kep9dBkH;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCF63606A335
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 09:16:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCF63606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XsdERcM+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Kep9dBkH
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BT7kmOZ451270
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 09:16:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=v5yhnp7T8vTVwBxgpVeATe3F0uaSqzPqc6m
	DlS97Uiw=; b=XsdERcM+fAbivtNoM1S95kp9dGaLpEbt7r87sUSx0aQQzwe3nsW
	UrpClDEnQT7HLGmel3Yq3DPfOWdlazGw/OyPm0jIBkx6dZN0C7xrUqCMcTprb3e7
	J4a7jeBOn53HOjYAMYiuMYaHyw2lZgAYcOYotqIlUH538hF9KWxeq/A94eBXRUsv
	Rmn0HhBBpzs8hrnwefTyO/oRNHDe9AQsoO8rkpegN1Gk26lRSCwadDtTq5Ka+UF4
	hdHc3jJfYk1BGtpjX/Car3hU94GGJbci8SQ9M1KcAx0CdsHnAzIXz01m4fLWZp1P
	eW99ETCMuk8DnNGS7/H8uYHECFAFn0jLsSg==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juw58j6e5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 09:16:13 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1dae2a71259so1945483c88.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 01:16:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798535772; x=1799140572; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=v5yhnp7T8vTVwBxgpVeATe3F0uaSqzPqc6mDlS97Uiw=;
        b=Kep9dBkHn+D7Jzu7saBjm/Rml7FX3jkvAJTHR5aHfBtQcC/OyqboNcnaqo1pfQL/ZG
         SjmZYan02d3S9fgJIjDI8Gv5whN9+Re5V6AnWjwXAXNRIsaGercLYzK3Io+uNJLamrW0
         FJRLOQPbAKEGXvCro4ESmndA3JWmKXg/LSOETOIuvYlup405CH0ulCrFrKzrw+wxfGQf
         0e3EjyAwamGfb4tNcYWex3ZHieiUhIhpQ+8Ye+4oCBb+JvQwkrn8kqiKDQyBqN0RQb1q
         xJ5P1b41xca9gtXwwJ/HjvGzwq/f7mbdRA/nv9uuZcox/ol+DTqmnzJgDaBTrNAghRMY
         YHvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798535772; x=1799140572;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v5yhnp7T8vTVwBxgpVeATe3F0uaSqzPqc6mDlS97Uiw=;
        b=RNOdutG0+HZfZiJEYgh+M//iEMVRdYjxrXQIAi19T0ttHqCc+gVoK+K64Xw4SWn4tA
         kFJZelVl4Wwd5eBHtdtuKauzB3JJx0ozturtulbdv9yXl6rpxMH4+d3fOwXa9Gj/3gqX
         ysq/Yr9v2kotfUDF5/q25cCMuHJ4uwIUHyX73yl/Vs/EvQUGIAw/hnZhj8sxmPFHk6Qw
         rxefKVddpTeg8FDsHV5yMSZe798HkGIHymuSTzHKbCFeRhRCJvBd1WBEL0NqGa98HBnn
         326keawa4oInoBYiMwdYotvcd6ibC3qoiBOVyERlPHw/xBB38K+Bx+Usk9+cU9Kf5Mjq
         iS3g==
X-Forwarded-Encrypted: i=1; AL+hErExAExSPMZ5GH5KItV/zgET6T1N2XneibzLM4hoHpFz7gDDE1CBsGrPCQny4iuBRQuXY5DZ4vvTuBTNCJmg@vger.kernel.org
X-Gm-Message-State: AB4q+uHp7emo4DwkdNuxxco5ApYkhqjEjGsp3HxguqPZdXbg6vw68N1Z
	8uZCev6bguTX1R2wHnaL9AGTRrHx1jYqw1N+zxtC4ANdNsWDBxC0fCUtL1/XroHlr4hAMsQOz2q
	+MendqGJx7ED4W/tDPZKjIoGdRE1y7R4kwvMvbXG/9HAEX2mvfI6lxdzbVc/067HJ48/r
X-Gm-Gg: AZFdTZc+BQfoRpjEby4252cZG/wgaj12NDPZ0oW6YLHwTaklcqhlJ38xxKK8JgcKSAY
	LUWo6j8VY84vvK705ri7Fft3cEkDGVXDCUrfXT9uAZ9iOOzpFMqHN6jNiK7txpDQn5lfrQ/eM52
	P6DQ/VlFG4CeQlhZ7bedBAU+l23+XkkFDtoz/zR6QjFqEzqoeIsFoVkkt7PagEpB0qvV2egTxRr
	kX3/zHJ9h1S3bUo8ciUhMRO2R6vMu9l1d5jt0YeofHnNxV4K/Kjr93esPvttaiIxYDIzNP94wH3
	4UtpyhzX2fpjFh6FsgBC4jLgfMMfg6aUloGiWqoiRVtP20lQsCGQEeoO3hoAZodusTUiXowW+It
	41aLe7oOcUYV/DqKRp+ALwz46rUExFH/WQgaYpPHtN6Gyca9Czy+ugcOCMAKqbskA/pLWcXZ0CB
	pjMQZcSmVnTcuWFwjbwAym6+v1PBdaJxY+sY9wCerwEMyz
X-Received: by 2002:a05:7022:b192:20b0:1b0:4272:4282 with SMTP id a92af1059eb24-1c9b7db2b97mr23922323c88.17.1798535772350;
        Tue, 29 Dec 2026 01:16:12 -0800 (PST)
X-Received: by 2002:a05:7022:b192:20b0:1b0:4272:4282 with SMTP id a92af1059eb24-1c9b7db2b97mr23922292c88.17.1798535771858;
        Tue, 29 Dec 2026 01:16:11 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c49572fea9sm79250232c88.4.2026.12.29.01.16.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 01:16:11 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH] arm64: defconfig: Enable Arm FF-A transport
Date: Tue, 29 Dec 2026 17:16:02 +0800
Message-ID: <20261229091602.2045780-1-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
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
X-Proofpoint-GUID: J9AOvRMaKSnQNbPZf93aDGIFaIX0L2nG
X-Proofpoint-ORIG-GUID: J9AOvRMaKSnQNbPZf93aDGIFaIX0L2nG
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDAzNiBTYWx0ZWRfXyU0TjeDogvY6
 aMn8M9KgLcJ1y2B8liLxljNdN6LF4flCY0iYmqzU8PWPqgCOIXNId7UHU0cznD0vvuGPnGnRdOB
 fml7JbsDZaVOId6/OxG1lFJau5U+D7kRUfPMt6O4mGTIyZICjYMjJ3oN7DyGOFZfBNfuU1SitEk
 ZHdVdo7LbIyKDEq9TefYgMSata+jBXXavadPcz4Pzc6T324y9btJxqJTfyPBK18I/CPV5MCE85o
 JVCbd/A2gz1YCNYQf7/9MhBRBoQ0XL3AGAPjVPndBK37t3gKo6yKdcNfXLkb/MkxaMuYGzMfF0T
 uQmUl6sqmhZeYq3sNsgC/n0IBACDxnYX1yFhxXUvqV/RwvbBQgxHyW0YuGnaSTAAHIVZVIhKeZQ
 o0IKFGrZGt3hSMXUYH4Wa3OLCz8s3D11Rf/PWPrxpfl3f+l1JVbmLTctyaVGBuqtkWym44oXYAH
 TCRaHgA9jr388CEiEQA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDAzNiBTYWx0ZWRfX3bK9cSHDP8Qq
 w9xwNoUBAEqMrliYiqaCAW+Szv+Bpddg0QwuLE/ojjfiWkhGonp4nGMzaixXpjmo+xgL0c769Pz
 T5RxF45qs353LtAq25ZFIlhbxN/Vplk=
X-Authority-Analysis: v=2.4 cv=U6YHnuru c=1 sm=1 tr=0 ts=6b337a5d cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=jVsha5wXaHL09qiK6BkA:9 a=Kq8ClHjjuc5pcCNDwlU0:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 adultscore=0 suspectscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 bulkscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612290036

Open boot firmware on Qualcomm Nord now uses the Arm Firmware Framework
for A-profile (FF-A), and the Peripheral Authentication Service is
provided by OPTEE through the qcom_pas_tee backend rather than by legacy
SCM calls. Enable ARM_FFA_TRANSPORT as built-in, since OPTEE is built-in.

Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 arch/arm64/configs/defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index 2125a276d778..37999a7a63ae 100644
--- a/arch/arm64/configs/defconfig
+++ b/arch/arm64/configs/defconfig
@@ -264,6 +264,7 @@ CONFIG_HISILICON_LPC=y
 CONFIG_IMX_AIPSTZ=m
 CONFIG_TEGRA_ACONNECT=m
 CONFIG_MHI_BUS_PCI_GENERIC=m
+CONFIG_ARM_FFA_TRANSPORT=y
 CONFIG_ARM_SCMI_PROTOCOL=y
 CONFIG_ARM_SCPI_PROTOCOL=y
 CONFIG_RASPBERRYPI_FIRMWARE=y
-- 
2.43.0

