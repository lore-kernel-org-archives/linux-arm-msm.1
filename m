Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796720604;
	b=OG/oIWiip+9wfTsSo1r8DcEVOUBE9Jm0xasHu3f5M9MImKPPLxrz3jla4xoLV7JpknH2
	 Y+GIFWqZ1YZQHmE5zXXCeZhUaEVdXE1gYhikzNVh1DbflRrrnpjMKOlJaI85m9f/cGHWY
	 4ifri9ShFb4m0ZguA7GNhgMRi3TNqdI0MLGwAm/ZcNoLNjehc1l/ElBkClH5qs4/PSSzK
	 6lhNfUMmrEYF3wa1hJ4FdA6C87gTZWdJOFDUP8bt6mVfLTVd/+vkIXmMdq+d8YC/I5Wzp
	 EdETWSKtAY+15Z4kjYQQmUuPNWGoc90AVhlbYEPpeGYuTjfU+MLdeFoCZ7vnqvH/Tjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796720604;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=OYMJV9XEbO1yxfKR5CQzoB5WE7NhYlTi4uLlR/pWJDk=;
	b=pEVNVzR61qXWnDW3a8UFLl6W4xxnEfyYwCs8BDVDn7NisXWouOxEgDlO4Z0jM+6P3md9
	 XlpIGBrCghJxO8eBPxlTHIWWmaproGewuLRbpZm31+pnK/LyQoC5az/cF6JeiUSZzIiAS
	 rhuK4zXo2P94xTOFqFp5Ed2VpYiwyw0lpueYmWtOy2YW5AUbCWII7P7Lr9qNogAkJv+8e
	 jphiIauwdCGTU7Frq6SGwp1QWRjgSEQPp9k07lslcfLdHiT1yhutuVP/4K4Vm9o3i7ENP
	 sZCwdKSUpOb9OGO40/3L54vYSl8U2hR2gVKsnAsBacFPyMKiAoF4eM/2IVT+kiNLedA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Puw8JWdZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kRnX6BOg;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 783F8606A335
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 09:03:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 783F8606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Puw8JWdZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kRnX6BOg
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B85vn7f4098349
	for <linux-arm-msm@vger.kernel.org>; Tue, 8 Dec 2026 09:03:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	OYMJV9XEbO1yxfKR5CQzoB5WE7NhYlTi4uLlR/pWJDk=; b=Puw8JWdZtG3FxTG4
	1Ls2xTgFmKR0YGP4YUbi+2zXguqrfZjW/1DDxRwQZLPSr7TzCPvM0BUdhTvE0QPC
	60Z04xXZdIwfIKFjbGlWmYgPDLtyuPasF8Rm6EfrAPMtQ5wsUaMdsYrV+kctzMbE
	GaLsSmN416SMOEB32Z0OJ5DRSjo4XyRHf0cojoBB/UIpOuq12rKB+XEHUsx752Wd
	yzR38XEI7WwXwDAAlKGiu8Z7kOJIA82/mABNa8TNMJktltgNLXyGtKhHlb9FomuY
	jsR8HgbkxvpRiRSTS6slh1+G06e4lrufYLTjJxHNQrHmCJ+/6ejwkmux/ZaTM1zR
	a78myg==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je58fj70m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 09:03:23 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8b60129a46eso4518777b3a.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 01:03:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796720603; x=1797325403; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OYMJV9XEbO1yxfKR5CQzoB5WE7NhYlTi4uLlR/pWJDk=;
        b=kRnX6BOga5q0nYnxZGc16SRQ+u5viLOtQVOdwGFQ29JCu2zTaM1UJ+AowvFvynov8C
         0gGAjSvJuulXwTxGRC7GpjzGJahdh4UokaztK3+L5OlpEpfVi8P71ko9kSadOkC0rWXO
         P9L7KwPS+RFy4yMLntiwkfoLbCFLe8xEBlvARahK6F8LpRHp9BSDiKc8cpW3laIlhu8O
         r8vFWWqcDorBgACXYIss/qzL5eKE5K+oZO8lSmup4ZLXr5iNiJtUZhiirYrKXuwPWdPG
         wj70laaKmF6/FsGhS9oLtIYGthuOQ2IXuj4Pk0I+eWwUujKNDieVURpm4PHOmWiYbqMy
         A+tQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796720603; x=1797325403;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OYMJV9XEbO1yxfKR5CQzoB5WE7NhYlTi4uLlR/pWJDk=;
        b=kFk9a10xxP+kpVoq5fNnVqvDf2yESKlgLZaVULQSwJS2FcZH0TIfwA4SC44INqn0tu
         R594vImyHCjV5SIYqSZXoIzjtoGRvKZCbMOolPKX2IsojTYspvmlmdpbYaiePLH7HACW
         bP1dr3I09JPC7y1m6iSQraoSZaTRxVUNmzIQufn+wGDEZHC16f/GB4bm5U6Qzfcl6NKE
         4jS+1cf2Q5EmoE17S/LevGN58VN+c3VMqGpCQmPlSdU+TAV7woS1bl+MkASIbA+tZ+f1
         lhzkKpOBbKtV2Y8PW5E4BC1PMgldFrwWoibQ7CIrNTe5FfnWChmXZjLN9OA3KccCouuS
         m1DQ==
X-Gm-Message-State: APuU4Z+yzHCMRMeqCdpf2Jm3jMYaPAZ7rVE6IULhKer5sc0DokoJWBas
	PE1BJgIJvt6s8uqLw82PxyVa+7z9CYgtQlHeAtm9Nf65n3mnBwyX0hyTKhKgEP2yP3pBbtsRbER
	tsGaAd93x97g/ByYSIUtm4ypAFg4dstWxSKWSfq8dUdw6x8auAQ+VUbyjsJk06Dp9gki+
X-Gm-Gg: AZFdTZcv5NVJMJhZwzkpTpnpF2EklejsMs756G/k8NkEpH/tzvywR418qarUkUFiYxo
	CPNjnTFe1rE8KSvSs1wsHLW9YtWmI8ViDKrvdPmVTh8erGeWxffb0AQJkoFYv0ljpP480o2rDsu
	VPn9Rkv62ihZhE1NUEyeKSlFos3HSdLfI2NL69bzjE8wdbEbCmTyBNlagmgCZxn0W9jgI2Oz35Q
	SYdMsMO0vIeLVSAvhqvljh7Zx/Y2qJXnU4AFBTLpMMsXDxZCaQf8/qMi48lHYDEf7HYWb8KYzSj
	y5hbio9JAojI9AhZ3TISEIJ40c4W1aUMKspLgrr0/5kZt96Oad/cVjC44DWfVydqZqEo+iEUpXy
	jcI8l2yp6yb0m0nVFpU1q0vakDq8qJSoXZ0duYHXlVMzBiyB59naht69Os4i36PRK1RnkULwMd1
	o1xY/n
X-Received: by 2002:a05:6a00:929e:b0:8e2:941a:7cd1 with SMTP id d2e1a72fcca58-8e2941a7db6mr3901949b3a.40.1796720602966;
        Tue, 08 Dec 2026 01:03:22 -0800 (PST)
X-Received: by 2002:a05:6a00:929e:b0:8e2:941a:7cd1 with SMTP id d2e1a72fcca58-8e2941a7db6mr3901917b3a.40.1796720602494;
        Tue, 08 Dec 2026 01:03:22 -0800 (PST)
Received: from hu-nihalkum-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e430b06b43sm622260b3a.41.2026.12.08.01.03.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 01:03:22 -0800 (PST)
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 14:33:01 +0530
Subject: [PATCH v3 3/6] arm64: dts: qcom: glymur: Add camera MCLK pinctrl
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
Message-Id: <20261208-glymur_camss_dts-v3-3-29cfeb218683@oss.qualcomm.com>
References: <20261208-glymur_camss_dts-v3-0-29cfeb218683@oss.qualcomm.com>
In-Reply-To: <20261208-glymur_camss_dts-v3-0-29cfeb218683@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Suresh Vankadara <svankada@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796720581; l=1495;
 i=nihal.gupta@oss.qualcomm.com; s=20260608; h=from:subject:message-id;
 bh=qg9xhNp2b3VvCij50tXb1pHSZNJewac3KbIaE8+Y5DQ=;
 b=aG1SeesrC1h3nPIJYrWWt4cTA93ItCuT1N/nmeZH7cKph2Yr7To9RqVmKL1H/blJa2IBsqPdh
 ln7a/kgbcwUCL71k3Pk9yyr0JufRpVxjmPg4vclr87PbrZg2W5eRNAP
X-Developer-Key: i=nihal.gupta@oss.qualcomm.com; a=ed25519;
 pk=DIbyFMNwqU/iMvU/0pCQp2wmRVgtHFBT3PcSu+A+Ncw=
X-Proofpoint-GUID: gy82XHl85mCYJUOsJyiUm6IM_o5MxQJA
X-Authority-Analysis: v=2.4 cv=bKyDs/+Z c=1 sm=1 tr=0 ts=6b17c7db cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=2qnOfyfvaCOp9XAszgMA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfX8rETRi/dgjip
 RjecnritsQmkJPcd6Gs7B00BUCjXS7fB4TZOZaQ/Bflq9NqYT+ffkKKjJmHxi9EJcXx0T7af9CX
 Uz2ab6w0SFwNZdEswEuMXipG3keWYwA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfXyInn/30fp/E0
 OnOOfSloNi8ujFiVPIzUecPVIBTz0MxB/01jAmGu+H/gPl7TwfLOPrlYNIT2Nz6WO8MATMNRGrf
 ctlDloMFIlUH++/YUG3lLZXdd4dZpWh4W9siVUeFC0uI7zaIA22MUtoYkBvkynYsS2JE6rT6wVE
 lOlowyFhREYV3QJ+3C0FSmWHGWofNl8HApatrQhgBN9np67Yj06ap7jriV5Q5vYqpUs/diD9EFr
 13OU+3BMmRVf06ywW/Khfokg2qb2iWIGUvmC0GBnurQtvIpN5+EPqBekMgvbSlHAp352gaIU5vL
 n5raF6plgHtpX7UfNedIdhVKoKFKh3U681NDoJO99JWp8QSZdjZ0vykP9Nij0hCwbgJ/joL/0Dy
 8Cu1vMG8SNDNxSX4lGtYwkEo4+TWR0Wa6gEIHqd9LI8/OLvDDC+YU023HgmpgymxZXJk5kOJVRG
 i+EX+5fEj6HywVLFp3g==
X-Proofpoint-ORIG-GUID: gy82XHl85mCYJUOsJyiUm6IM_o5MxQJA
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 phishscore=0 priorityscore=1501 adultscore=0
 malwarescore=0 clxscore=1015 suspectscore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080030

Add pinctrl definitions for camera master clock pins on Glymur.

Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/glymur.dtsi | 35 +++++++++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/glymur.dtsi b/arch/arm64/boot/dts/qcom/glymur.dtsi
index d6284ac778460aaac837c89db22f366b93a4aa9d..2e97478a994812bb74fd62a8b6c353f2906fc4b2 100644
--- a/arch/arm64/boot/dts/qcom/glymur.dtsi
+++ b/arch/arm64/boot/dts/qcom/glymur.dtsi
@@ -7367,6 +7367,41 @@ rx-pins {
 				};
 			};
 
+			cam_mclk0_default: cam-mclk0-default-state {
+				pins = "gpio96";
+				function = "cam_mclk";
+				drive-strength = <6>;
+				bias-disable;
+			};
+
+			cam_mclk1_default: cam-mclk1-default-state {
+				pins = "gpio97";
+				function = "cam_mclk";
+				drive-strength = <6>;
+				bias-disable;
+			};
+
+			cam_mclk2_default: cam-mclk2-default-state {
+				pins = "gpio98";
+				function = "cam_mclk";
+				drive-strength = <6>;
+				bias-disable;
+			};
+
+			cam_mclk3_default: cam-mclk3-default-state {
+				pins = "gpio99";
+				function = "cam_mclk";
+				drive-strength = <6>;
+				bias-disable;
+			};
+
+			cam_mclk4_default: cam-mclk4-default-state {
+				pins = "gpio100";
+				function = "cam_asc_mclk4";
+				drive-strength = <6>;
+				bias-disable;
+			};
+
 			cci0_0_default: cci0-0-default-state {
 				sda-pins {
 					pins = "gpio101";

-- 
2.34.1

