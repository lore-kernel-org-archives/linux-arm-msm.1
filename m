Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797833802;
	b=i/854aEAyT+DOGuhl8In6Lc7+hdazOsopawnw2xAFqjjiDsiBxgdfYQiVfA/R61QKwKJ
	 zDUZ8v/VFI3ZPFdJSjvoH489xucj8IvFknKynjrCXKo22fT5CswQuSksAXlXgtSPVJqF5
	 djg2Jy5kDTcA7zxHeVlsb18o52t0DQER/Z0oAnyoAI0IsvMks+n2Rg9BePt2hJOMFUM5Z
	 oCs+C5aYIScQcXLqGlqgBquVaRX/xmtShR/uK2dUQK1WqkINdngy/+RPk9LPzw1fBo1zt
	 hQhnkhAh4bCyOdoxujzumhmo44eavyS4FUgwBo5HLFGBb9t2umdg+LCe2EeptMKmcxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797833802;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ML9tCq3/n1qFsbS04uPlTWAzQeW8dZ7EFn3dXWXTCpo=;
	b=KfPQjcnArLx5taW0U1cw7f4s0rkBj/UdfYsPO6q6oDYYMQ9ce7rtXOSBOVKoBS4RBo3L
	 6QOzE3GsChN6veGJOzAEbSrabpHo/PAqHhLqGKqNAtMrQHZuy1rRhKm+Vvy0+nO4MR1vm
	 wcOShLAfiBQ/oFDajsQCgueiCI/PnZv/ZkZZb0rr2Ya8BPunQ7lVAzBzfolfKg7Ynibcc
	 vnbWbEb3JklR5PvpnxiUIpDFfSoDYkE3fH0/4j+wLKQLg6NrtamaUF6/TxFd4TjI8xXsB
	 l5Ywa7PmYRj8zQvNaen3VH6BjSojlDDWNKl47rhbl6sXY02ZGHsA9P57P9Gb39Z+ZJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="GNl/tlrF";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b4ouPFe8;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE9B5606A334
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 06:16:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE9B5606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GNl/tlrF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b4ouPFe8
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL4auHB2309738
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 06:16:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ML9tCq3/n1qFsbS04uPlTWAzQeW8dZ7EFn3dXWXTCpo=; b=GNl/tlrFukqYZBDs
	h8Z/xO/hIGsAq0MvkeOirswTIzcgWdvkeHoscsrLHPHcXR449VN2RAgYG9/T0XZ6
	gHWHoM5DLxLXFY8gIkknfCiT3RZn+Ot/oLZblpzD1Oqm0S+nZcoFZM1x6Oo1569O
	Pamprc8B1RjLqn/ynp2C/FxSdyDZAyO3o1JTg/yYGvYiPy8DIuij/w2BKhbkBxpb
	3Fug2wEWOx6tDPeO/Ib/fUxv0FQFbZBVCB7cPh+WTm+sfbY+q1MXNCJwNcffKxi0
	rLZ3tciCrlvx6ItKgsiYhwlHUn1lMdNjkr+QZmGhIfwQ3deugD+QS5CXrqII+kTa
	CZhnCQ==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnfmew9tc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 06:16:41 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e0d2faaaccso2683432b3a.1
        for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 22:16:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797833800; x=1798438600; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ML9tCq3/n1qFsbS04uPlTWAzQeW8dZ7EFn3dXWXTCpo=;
        b=b4ouPFe8jvw0inP5HFsB3/MZOkNbTDfQWr2BnZPI249tIjPGPB/R7Sh9R90Cj28hu4
         cvWL/GaFD5txaMdzMJBZKdEefXxle6NBrFS+CR4VkHnovpEvuAD7tyHjYGbv449ea7tq
         YELWYm0g6qUdQPkD8sxS5jmQdDisQnaqAOow9g/nsMb99W11kb0hKZQm7CskTVOO3+Uy
         Ekgyqbr+VNQBPqI0Y460nFQGrna+J0JydwgwlK/hCvCPo3RzfOnVcl7dnt8482xCQ88f
         UI4qRJeidPpRzMkGF45knwrsg+kB5PVG5k1E6tFnkGoD2fTOPMOiomOwJaZQUwsyIidy
         ktqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797833800; x=1798438600;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ML9tCq3/n1qFsbS04uPlTWAzQeW8dZ7EFn3dXWXTCpo=;
        b=SRwSK1VmQJglnCCpLRRpu0WV+XwYXmiNTJG5tzpiATBsuYVQdaFDh2N6nrTILCEsQI
         QwL5dQFj8dL9X/wVlgnsMick/vZXmHQPYpncJN8odpm/UynfBn1K7Rm4ysAgBENcwZyw
         4zSpHDam7xaVPKu5whP770yRoVffbBgY8OKlWRC9vKorS3KfhGn7F690BVj+l+kwwY5n
         ra0A2+onbOvicwP58/1lIs3U9ynYhPYp1d384jRNyz41reInns0OypOB7wad6Eh1WNXg
         ESTtWcF+1wcwm91d/iEveE/VnK78Pwwr6GYgdsZvKatjgTITpDUyDr0z8V1tM4Hp+YNO
         P6IA==
X-Forwarded-Encrypted: i=1; AL+hErELJ64dc1MA3lOykpJf2WmATzjmPFjyOmTFsbkUkG3Etq09pxt8TfdHM4n0smx2cjBolXNJmErezlRD5kNI@vger.kernel.org
X-Gm-Message-State: AB4q+uGVJ6kgrxTVED5HnszZblySrPFhwhRlMOSQp7h2TiutRgs+DbuY
	bF2y/LBwXx3xFSEuyVXxdHrzYf2PmVVTEuKIoT3kuj25AUzgK7cKsNT/aNrs1k9tkHBDTjcOOvf
	cwgbGjnEnzkFG/5S92LSSLoBMfxnHxMfVZ9GTXrX8yh3QUyH1VRqRZdD9+TQp5L1T+trbdeenM2
	NS
X-Gm-Gg: AZFdTZfWSzUIsyraghWswX8KzSgvxRp+Y0bHQJAm6oiH3XAXv2B4fYUxbIZEKwma9kE
	cO6YdhMRdzpQRAAqB1yLA+TPNwfEzXFfDtaeQQnFloR6GNlE9Bwmq+/v4jeCzJi3ViH9XbCaUn1
	EijwJXowYwP7MS5Uwjoh2X3PMb8Y0mEZo2sqQin4xJnBAkGVE40hqCNawwnDOuNdDQcYqWzGsem
	z1SCsfMeuooelQeonRv19ZsUBOXeqLU+kfNxbUMEAaGMtMcymvY781+LtHnNPVmH4Ag6V//Wa1S
	GdtT/CYgdk8Cfu8oNE4PiszVV8r1VENTAwTHMKA8Rfh8qTPc87XxInJ/MOnbeemwdOFyE0pDSqh
	yAlCqoYnkBJ/G/MTCBTRBYMCtz403G5wFE3Bllile/hlleVBPJUfuxjYJ0ejWBSIw/4mSonfYA1
	WFjiphrZjL
X-Received: by 2002:a17:903:110c:b0:2ef:dd60:39c0 with SMTP id d9443c01a7336-2f58cca145bmr50980885ad.9.1797833800285;
        Sun, 20 Dec 2026 22:16:40 -0800 (PST)
X-Received: by 2002:a17:903:110c:b0:2ef:dd60:39c0 with SMTP id d9443c01a7336-2f58cca145bmr50980715ad.9.1797833799842;
        Sun, 20 Dec 2026 22:16:39 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212454sm37243755ad.19.2026.12.20.22.16.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:16:39 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 11:45:12 +0530
Subject: [PATCH v4 14/14] arm64: dts: qcom: hamoa: Add GP M/N clock
 controller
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
Message-Id: <20261221-b4-pdm_clk_gp_mnd_v2-v4-14-48b583f54dd6@oss.qualcomm.com>
References: <20261221-b4-pdm_clk_gp_mnd_v2-v4-0-48b583f54dd6@oss.qualcomm.com>
In-Reply-To: <20261221-b4-pdm_clk_gp_mnd_v2-v4-0-48b583f54dd6@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-gpio@vger.kernel.org, netdev@vger.kernel.org,
        Taniya Das <taniya.das@oss.qualcomm.com>
X-Mailer: b4 0.15-dev-aa3f6
X-Proofpoint-GUID: D1YKmYuvffwgaKXZtI2PRVq9she-1ShL
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfX/fYNGTjJ4z/R
 71cxa4+nmrPEYPHxn0LJPWd9/MhF1qLCXwEvpX+YQG2r7aCPC5g5/LRim+ghfQ4aPKl4tQ1hB5a
 k4J3NqgN4xORdpIHtisI2nsX/pfuoGcm9ffoaQpmcvFVT65FsqxwrNeopehTEKzok25ARAeXAsO
 p6aQJs2mQiZFMn3jaf0NP6GisuJOcinLut0ujlRZ63S9cNEQi/76d6KbGcXf61hWUKWdY7LlesI
 Pidh8ozmERIj06JXIlQBDokMyZfvh42tVPnaqT0/2hh/klYt3KjpukArD11bk+clkLlkxOruW6B
 NKXWUCOtWon8ZrOPguSZGgvR7uqPYAKY1vqQHYufAvAay1UBDtrCHYR6ub8Q6mUV6fTBDNihgNP
 AvYswb3qfADhHHVNz/g8zCcESsG507Qy8/b5zVDZAGpx0+dmijO+359PR6ily0jxKBrPiEuzNnp
 tXdtCrV99gXQmsHsr+A==
X-Authority-Analysis: v=2.4 cv=V9noQuni c=1 sm=1 tr=0 ts=6b28c449 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=DO2NJgmpt7y3e2KGL1IA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-ORIG-GUID: D1YKmYuvffwgaKXZtI2PRVq9she-1ShL
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfX02wvMIUecLtj
 AkgGUPAUSn3WjBxEv9Z0M11b3yMUFAESrYkDs1i7+RHBMP/Vz99Wm0BNjMmq1uMzlOl+Vg+7Cpm
 vu7gsJEhjQ+8wFLg7NfEvn9BBTUFwTY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 lowpriorityscore=0 clxscore=1015 impostorscore=0
 bulkscore=0 priorityscore=1501 suspectscore=0 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210017

Add the GP M/N clock controller and its pin configuration for Hamoa.
The controller uses the PDM XO4 and AHB clocks from GCC and routes its
output to gpio53. The node is kept disabled by default so boards opt in
explicitly before the output pin is muxed.

Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/hamoa.dtsi | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/hamoa.dtsi b/arch/arm64/boot/dts/qcom/hamoa.dtsi
index 7d540e8394522471484bfecfd54af05dba036bd2..012f8960f433a900384b2d4c0fa374fe7f051326 100644
--- a/arch/arm64/boot/dts/qcom/hamoa.dtsi
+++ b/arch/arm64/boot/dts/qcom/hamoa.dtsi
@@ -5126,6 +5126,20 @@ opp-202000000 {
 			};
 		};
 
+		gp_mn: clock-controller@88d3000 {
+			compatible = "qcom,x1e80100-gp-mnd", "qcom,sc7280-gp-mnd";
+			reg = <0x0 0x088d3000 0x0 0x1000>;
+			clocks = <&gcc GCC_PDM_XO4_CLK>,
+				 <&gcc GCC_PDM_AHB_CLK>;
+			clock-names = "pdm", "ahb";
+			#clock-cells = <0>;
+			pinctrl-0 = <&gp_mn_active>;
+			pinctrl-names = "default";
+			assigned-clocks = <&gcc GCC_PDM_XO4_CLK>;
+			assigned-clock-rates = <4800000>;
+			status = "disabled";
+		};
+
 		usb_2_hsphy: phy@88e0000 {
 			compatible = "qcom,x1e80100-snps-eusb2-phy",
 				     "qcom,sm8550-snps-eusb2-phy";
@@ -6452,6 +6466,13 @@ qup_i2c12_data_clk: qup-i2c12-data-clk-state {
 				bias-pull-up = <2200>;
 			};
 
+			gp_mn_active: gp-mn-active-state {
+				pins = "gpio53";
+				function = "gp_mn";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
 			qup_i2c13_data_clk: qup-i2c13-data-clk-state {
 				/* SDA, SCL */
 				pins = "gpio52", "gpio53";

-- 
2.34.1

