Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798402616;
	b=B33pQzCv9TQCU1E+wRs+JBtYB4EOtQ4XAk0Z5IndJZRXWXwGdU5pxiomi3tf7WL5EzEW
	 SsOR4U7SUJaOV1EjwCTc2Bs/TZ+VzV36Ky+rmG5XnQWlBwxx5qUk2gzA/NZABqY7lP5s0
	 AHqWpzYgrfP6p9Qy6nZel3bXgocFkMfipgj1EEpJk8sv3L27YSwY1ApySy80eqNSk4qPo
	 HEuDTJ6F8VWMVaqYtMdHrGDeUsPdjrGca1/iymLyhNesh1iYw/P41xUOcX0VT/HtgiNRN
	 +yLLwq5gPVb859SKNyLO3OfTl+Zy+PiO0TG0AkEzQnIpNBNybVJrTgZeLR/N3JTAxOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798402616;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=zH5tKjEWy43ldhc3VPdyDmVZVIB4TEH8DScxsQsrF3E=;
	b=qLPoFmeeBLdP0s18ATRsn5xT7SVXkR227E+f3L6bvFI9EVdYsSVWDigsnWIh3emS6djx
	 UX/uoRZvcjfkGscUoXSI/dzzOvoCNJ+Ed3mCwrsjwItBhH85ti9bYGyWESoLlkRzBf8S7
	 TjzEZ463aCeC8PJP03ZEggyrT+QTTLvaW8qVXS0B1l1QlGgwfXQXxKLAIL4QL7YpUKdgC
	 dc1ZkfadKMBE+G6YYKNf6sAylFyvgHS91Z8n0UEAm6pB517pdhEbdfa841hBeiNan2Vg8
	 wOLI7Xl9V0xPtXB+UphJ335z8sP/3Slr1DNH2T7tO0hbrXuW2a1DuI0v9nSTcIQrHVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BY+3BM17;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OLJbMnGI;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DFBE606A31A
	for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 20:16:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DFBE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BY+3BM17;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OLJbMnGI
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BRK0wXR1101939
	for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 20:16:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zH5tKjEWy43ldhc3VPdyDmVZVIB4TEH8DScxsQsrF3E=; b=BY+3BM17u9C7IzLL
	KxSQ0rOwo8zTd8+313CgzrhV/xTZTLrWDbNXvjFVtWOLTwmSYl2FI5SykDSuKWiI
	0hk3Z9SzYY/Fxibrilz31bGRyg9lVC6C5K05QK7RuBhu+Atmrii2HVkTZc3+Y2Es
	WcCvGIHJDPmvPVhLBAE6jI2UblHvHx94OATbZJLBInyxW0eF8hykEWmvXeYUoyqX
	yHgqaj6SN/0+4fO1JlowsiEsEcvxEY59hzH3lHolvShN7F9sshC45Z0vJpEbbLHr
	d1D+WUyiXo7glIHv5Kc0Nhrf4x3o+6p0/7D8mc8V5TJLrWYO85eLMsm+J4oPUyVJ
	ESlQaA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt5t0u1tt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 20:16:54 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93909014c85so964301685a.0
        for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 12:16:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798402614; x=1799007414; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zH5tKjEWy43ldhc3VPdyDmVZVIB4TEH8DScxsQsrF3E=;
        b=OLJbMnGIYuSq0O8bGJMG2p1IgEKETOACyBqPDYA6pVPLh9QZ/ZA6+zde5q5rvThzwc
         ar+Q29iEG5UQep8PzWxuytLL+TeOEty7dfejOrNmE8xXertm1KpfPTwV54wB1gurVYDP
         +aaE4INU9S3MlM6AV3YIR9tE0XL43XcFv4iwRgKeb/L4oAg1TKazOjj5ddHS1jLiDAil
         B+ms90Dm/ifd6DUpMvBtTYjXuPgUAHjX7OGbTKMRjURRJl5vK8t3vBONDh2jywHM9rX4
         JGeYdyjxCbDtXQuS9kKIn69fPpiHfRUZ5daiUCoB32CVi5rH3E59RIoBxZs+neQnn+Tb
         2tJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798402614; x=1799007414;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zH5tKjEWy43ldhc3VPdyDmVZVIB4TEH8DScxsQsrF3E=;
        b=JYE4maM9HiC5mzbHjIHZYFnFDdFkceKt2UI3pQBTwNgnpBJ1coZJ8NivYpxB/igWqP
         MSqhmjSujgFi3b7nt7uK4mwSYE3PnpLVOMycMCfWfOPcywytkLHjJChMF6bcArlAa2nr
         Bu+6a+9RUrBF9KjGRIxXddmuWlaikeCK9QhCoio4e9oUQ2nlgMBrM/E2hzFyewO+j1Dz
         VaKvCfJWjwWBVbbGCFBtwJwFlZy+JMGLq5iFfrkhHV0NVFYTxvGM4t/n3qrefVcG3Dzs
         xyAPQvHcSJHRgiCu+3c/g+o0HUz6uYvWvEGljsgXGRIioLSMi1b2bquTZriQDFpiRSf/
         gaOg==
X-Gm-Message-State: AB4q+uH9Zifq8dJI3HeOdT5VfNcerRkPW9FV9bv1WkQONRoXEJrs5Sj8
	OM356XFoMZhavdgmeMmfW1AgvmuGDsElmauhJHTaYNHfx6tlsTuCn9k4kxJANDwCU5ESYrCU+b0
	tgdooVUKQ9IPZG0e5JWw5vD6tFhdE7irWAiuSZ+EIqYlyidqA9tGyVCOkxbOrqADWOk50
X-Gm-Gg: AZFdTZfqF8nKUrloaQel5m7oodUkz24H58pbqbRirH+3+/NDC0wW7ELPCb0CrfmCFwm
	PH7M+olfXAwL9NV2MQTUDa4nunf1JHEF+aQrU62//N7dh4Lim8FMbfL89FHq1czEtwIH+xNCC2E
	uLza/6BC9bfXMt7Gn3brR/YAqx1RrbQd/oYXjFf16oj9pHHXBb5t9zC+XMK34mQsf0yIq5Cl7Z7
	pNrZ9GWQZ/qGNYfKMmiGAvZhNnVOGnIUIXzkMqHuHsT766nugAplxTPoQWp06gmbJNFWoqjq8Jd
	lwgZB/Fp11KBItSIDm9Ugswrt1fkQAPDOLtNi1bEMtIun4d9X/LpPUJAZc5tbAc5AnKGvagGWqq
	OesnDqsJPbJ+3NeQ1aza8CUurUDiyjxyLiAn5UiyqnLPb2yH22DhsCT+4ci/9Moee5VEFf0AyDv
	UOjB7A5iSkBPFnytF9UD4Enegy1m+/EABG/U9IBMgtaxUiT5tEyw60aI5+7VCXCxEiBGssR5bS
X-Received: by 2002:a05:620a:2a0c:b0:93b:e5e9:23d9 with SMTP id af79cd13be357-9562c2ecd09mr3546653985a.23.1798402613394;
        Sun, 27 Dec 2026 12:16:53 -0800 (PST)
X-Received: by 2002:a05:620a:2a0c:b0:93b:e5e9:23d9 with SMTP id af79cd13be357-9562c2ecd09mr3546649685a.23.1798402612899;
        Sun, 27 Dec 2026 12:16:52 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5d413680fsm1989992e87.52.2026.12.27.12.16.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 12:16:50 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sun, 27 Dec 2026 22:16:35 +0200
Subject: [PATCH 2/2] arm64: dts: qcom: sm8450-hdk: specify WiFi calibration
 variant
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
Message-Id: <20261227-sm8450-hdk-l7e-v1-2-1fd1383ecbf8@oss.qualcomm.com>
References: <20261227-sm8450-hdk-l7e-v1-0-1fd1383ecbf8@oss.qualcomm.com>
In-Reply-To: <20261227-sm8450-hdk-l7e-v1-0-1fd1383ecbf8@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Jeff Johnson <jjohnson@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        ath11k@lists.infradead.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=946;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=Ublt8a1EGX1WtCX4dd+HJeZO71IEw6MM5jB+sBGImUY=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrMXIpxeJNigA38CinXDvVyWAWEITnyVpjTnr7X
 tTicPRz3duJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazFyKQAKCRCLPIo+Aiko
 1ZZZB/44necsYpwjhk08zqNJkbkvNgWFA2csbetcMtLQQDi9UFdq5tFsX9vhdDknm8rWzaHrz6n
 9cqA240z5+J3DHiIgT1S5yZ0k4mcwh2g1R+5a7tulxuBS6K8nq5bt1JFekIaCOZfV2xoFwXgcYE
 pUpnhcJB21febTPYWBBZZlYk28EFlbdBNIILSRkwHAxYdR5qSkuQEdx9KfijNuhlIj4iGyI0Ana
 KfD5QlVzaDBUk8OL6HpMjLH0GB6A5pTgKxw3e8J/hlKJkBkcUyXP0P0QsU1GKWk9FbcoU1In2T5
 KklIfYi+mPXs85n/o6SnbTlQReMHu6Xtzi/CmgHz4YZ38Rfj
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=T/8Z3PKQ c=1 sm=1 tr=0 ts=6b317236 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=Ci_DdOp3JmI2WddLBCYA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDA4MCBTYWx0ZWRfX88gpCx60ZrL0
 q0tUZ55kqWaeatToLo0roP4smJ5RPFCh/5EJBLQhDvG7W4cXVcR9Km9vLlTar036s+WUpUYpDvb
 XUEFm5WRw82AOv1xkMcZBR9KTb55KPWSk1Xk0Vwt9SSeuz9RV2zv1AgrLO0M44KZqU6lf+X6lO+
 rkLgVIjyBO98XntQYCxBIYjGYE7pSouWcfahGgCwDRhBFqc7DOcyd2g8kYuhL0dyvYFQ7JZoleq
 M3gg3NQRct2W7dIn0O2OPlrMvrLsXA0GiNq/npkKEA37UXjT+lB+rNxkkV9agzTyZTTUz1ZjSj2
 YJv1g5LBiOq7Ga6OO1tLzdZ8ptUDL5iWmpPx/9Zrbajn/o5hSAgujf7YOYl/uNwq8zYPPVcj0WE
 J2C2qvTJ+jayjUWRB814y9DGPeEFJ73oPgLA52dWeecjsyfGIbioAw93aHF/HotxmsT0HF5y2nM
 ePePm9juuzDEDZHqLjA==
X-Proofpoint-GUID: clZuvqCsqce0eJ9YFAkkXilhyuUb6twF
X-Proofpoint-ORIG-GUID: clZuvqCsqce0eJ9YFAkkXilhyuUb6twF
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDA4MCBTYWx0ZWRfX8EiHhn+UQ+ty
 FIMRz7DTMpoeDLvjpHaIXlfa4Tv8Vr9Rj8/jQNLEebc9KeUaFEUDx3RDGReIwB+KX5HYESlxbXS
 LmezBBSGqdFTaQFRGpwmSjpTTAZ0LqI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 adultscore=0 priorityscore=1501 impostorscore=0
 clxscore=1015 malwarescore=0 phishscore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612270080

Although WCN6855 on SM8450 HDK is programmed with a non-default board ID
(0xa7), nothing prevents other boards from reusing the same ID,
resulting in a possible clash.

Follow the lead of other boards and specify the calibration variant to
let the driver pick up the board data for this particular device.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8450-hdk.dts | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8450-hdk.dts b/arch/arm64/boot/dts/qcom/sm8450-hdk.dts
index 16050140a320..e4cf6cdcd369 100644
--- a/arch/arm64/boot/dts/qcom/sm8450-hdk.dts
+++ b/arch/arm64/boot/dts/qcom/sm8450-hdk.dts
@@ -777,6 +777,8 @@ wifi@0 {
 		vddrfa0p8-supply = <&vreg_pmu_rfa_0p8>;
 		vddrfa1p2-supply = <&vreg_pmu_rfa_1p2>;
 		vddrfa1p8-supply = <&vreg_pmu_rfa_1p7>;
+
+		qcom,calibration-variant = "QC_SM8450_HDK";
 	};
 };
 

-- 
2.47.3

