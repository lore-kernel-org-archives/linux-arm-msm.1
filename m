Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798313963;
	b=rkSqp3bnfUVx6L1nPkUh1oun1kWT1VOm55Ll01YwZ/y9Ew+HDKfgPRRmCbIkaM5HHgMn
	 jlOOGrMKp7dICZoyhwIRg+MoaWEr39a+B3hiKh2jTm6T2al0BK6ZfIM49HtlTYTw3An2H
	 MEFb3VTRgsUSLIb6BjXEbpFynmpRc3ebS3rB3A8EgZdSGy8M48Q26vrb49LKNP4M1ftoM
	 s2K71a6ncdXiEzOE0j2xdld+INBMikJOXfMyio2Dw3c2ahyUzwhhiKKMYlTzzFhnMWjdB
	 rYLlUmVJgf8VdfAkmBn5ClNofWKD+exQCS/SpDX/NDCxZ7mH5cKEKYWJmR47KPdO2oA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798313963;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=MnWzttLsMJQDRCQuqBGhiSw6AFqSYV9yfR/0d/Z+uU0=;
	b=M2nso94L/hwlcZ5Ig/kl3lssMI3kgziVtjAoOqIOwJpkHy6VEedIB5aBmcCHovDuJZBB
	 B7UcKp7UWnlEOGHDNXF9Kfx3FknOPw1FMmHTe9EOcVpJ/sfpUQMAEo2SfRnKjJOF9Mpto
	 BKAPg9JBnVVyNlHnF2Wpmx2xKiaDfaZQqPbTo+3On1WuBst8KoZZXMRPTu73ez5oJH6bg
	 j4IBFW2ii/ePovsTznavgRhRLRyc1v3Mg1VFHNdR2X+aXyJN9PRqVMwoAPQbDnu1A7MnY
	 4WYz+iVc/YxgChhDksloIlCZ0umI0r0EglXU+LD0sprwbAS9Op0OXdORjMy8IAhZk+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Bo8ifxbP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EduaRsp+;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B19C606A321
	for <linux-arm-msm@vger.kernel.org>; Sat, 26 Dec 2026 19:39:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B19C606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Bo8ifxbP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EduaRsp+
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BQGwLZN2813920
	for <linux-arm-msm@vger.kernel.org>; Sat, 26 Dec 2026 19:39:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	MnWzttLsMJQDRCQuqBGhiSw6AFqSYV9yfR/0d/Z+uU0=; b=Bo8ifxbPltTqVm7P
	wKYomXFmd0p1AiuMRMZK7FXIT6WjEq/HRjdpM6faxvJRuqpaXDsVvVZ22HV0R54F
	KRDBxdrYNcywqmzn2MC8348NZuQh9wYg/bcEsdSyC05n7/iJeKoYkjK0efMNpvYi
	Vn6gxWb9C1RcELjS4tFOFHHZFYdmcqdNPiCOt6skkLXQnJGXluEYPiF+pc1lh4HG
	y3dOUEvsUcBM13290BJbwXjf1EIn5bka05RxjDhIPW6tJ6HkR/KonVpCPRuwJ0Sd
	j7zP16ZaWbBk35leByE8HM1DYeZYej5UHoVd8BayHuldbgDqBm6Xm1kwFEdP5VRG
	3vwRZA==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt39f9d5r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 26 Dec 2026 19:39:21 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f400b34631so63407035ad.2
        for <linux-arm-msm@vger.kernel.org>; Sat, 26 Dec 2026 11:39:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798313961; x=1798918761; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MnWzttLsMJQDRCQuqBGhiSw6AFqSYV9yfR/0d/Z+uU0=;
        b=EduaRsp+Ye+lQd92637BICQsV44AyaLmzEayYMjbvzeNpKXdQ/ECGCZDOhRYM781dM
         0TSCi6O97aVEc8QBPWwSyW3LH0jlCbk6O1UhHmLELmpfpeYht0ACduL2sbdv4wc32Ge8
         gGvrhNT0fFfFnFpj48qRvNs5lm4BF13UK2t9Kcct6S4JcjT/3QOzEXRNuvAMtk2gj+4u
         Q6d4higjcmC90bX4/d87UTwhX9O6Wt4KmdvTjLHJWWLf0WmzqEqVzbSkm9qyal6d40VB
         TRm2vyDPEfpmTjja2yp91W1iHXpXBWOMYnwnwkHLa47kAvzBBrhG3b6+hoCSFOg+LfJz
         /EoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798313961; x=1798918761;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MnWzttLsMJQDRCQuqBGhiSw6AFqSYV9yfR/0d/Z+uU0=;
        b=wvPx4aZN85IG94g4r12thg65haFNCbLhoYD7TykTbNLu78mvDPlaSN8Ot5s0EEf+hh
         MMjGkQx8HiUCcOzOB2RSOi9C5UiLqcqoQmi8upvcvjZhCKbqB8yBNZ6+vycIkgrXPLHG
         3S57/DYaWA2mYw/1muADpdIRqLMNddBEgFztSTtfD9w5fkV3ewS904QJ2rif+K2VHQtg
         umutH5IYRZ0dBFUDZ/3vQxQlLQggCkO00IDAVoeJ2cWKjgNxuzEAMUfGx4ih7j1LL+ET
         MZ3UlM2s9TlMQEbD+3uIxYXwZodiUMPeNzpuwmfVtomkPI6z9jTh8Pwf0mPkh5o4tenz
         NDqw==
X-Gm-Message-State: AB4q+uH0zRH7ZbgrHFKX48eC9dVeIXNodeCzUrlWLAKco5YqVgRli/j3
	Yrii0zM53WvMhKozmkYy8JVM91pRqQ8Xy9AWeaEvdXM1V99NBphG1mZMoUY2ZNRZ3juZR7wO3IX
	2YBMibBYEpGDsJcjIS5PmoT/6jezet+R4xldYCYJ0fdXIXlgtNKbmpWXq4xsLRz2pKtM5
X-Gm-Gg: AZFdTZfDrXk1dFRnTC9FqlPcuo59lTjuEq1vTGaRwXdjqcTunLvOdkO2mayqWx4zLwj
	WkFJmEOjXE6N50TZsn602gIJWQs2Rq+W88u9AYmCpdpa887CmfzXEaabbIwBwhX+Ce0TaYe+tRV
	G2zRo3Bil1idZZS1gnS6PczzAU76NYCy/nlm77TtlUNbHEQBA4ol9AMFFmV0vsn6s03oCryqatC
	3gQ4q9hkxK+32Zb8EhCRNlDiPlN6vKy7ypUN50SPrDdoZA3ZPlV1YthlycY8DYp5UMm/RwCXfqW
	MaVLDGGeFMRuu6VRMi1OwguGSx4xr62UcuxPK9yQqtttjR3qgtwfnlFWG/sgYIwcEXTX2BZlA95
	0hYjxM7O0un3EkceQhSKixmTpAX+MTkGUgzSe+YGzu2h0MVK2R8aQMjGO4VoE/Fnd+krK+3+OYJ
	BD3CErqVwVbYlSSJaK/E8=
X-Received: by 2002:a17:902:cec9:b0:2f7:649d:2aa7 with SMTP id d9443c01a7336-2f77238f317mr148221475ad.53.1798313960832;
        Sat, 26 Dec 2026 11:39:20 -0800 (PST)
X-Received: by 2002:a17:902:cec9:b0:2f7:649d:2aa7 with SMTP id d9443c01a7336-2f77238f317mr148221315ad.53.1798313960378;
        Sat, 26 Dec 2026 11:39:20 -0800 (PST)
Received: from hu-mchunara-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f79964a40dsm73418445ad.47.2026.12.26.11.39.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 11:39:20 -0800 (PST)
From: Monish Chunara <monish.chunara@oss.qualcomm.com>
Date: Sun, 27 Dec 2026 01:08:53 +0530
Subject: [PATCH v7 5/5] arm64: dts: qcom: qdu1000: Add sdhc dll-presets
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
Message-Id: <20261227-sdhci_dll_presets-v7-5-d1dce62f3ddd@oss.qualcomm.com>
References: <20261227-sdhci_dll_presets-v7-0-d1dce62f3ddd@oss.qualcomm.com>
In-Reply-To: <20261227-sdhci_dll_presets-v7-0-d1dce62f3ddd@oss.qualcomm.com>
To: Ulf Hansson <ulfh@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Adrian Hunter <adrian.hunter@intel.com>,
        Abel Vesa <abelvesa@kernel.org>,
        Monish Chunara <monish.chunara@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-mmc@vger.kernel.org,
        devicetree@vger.kernel.org,
        Monish Chunara <monish.chunara@oss.qualcomm.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Ram Prakash Gupta <quic_rampraka@quicinc.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798313931; l=881;
 i=monish.chunara@oss.qualcomm.com; s=20261028; h=from:subject:message-id;
 bh=5T9U11HIeU4JUelNgN0OpUd5LxSuRWkQffOdNvxHIOc=;
 b=mxTN+DZeXbiAFM1lvwMdjwA3MyayvTvwWO2BOjgEAtbq8LWNjgHEKiDQXnVcVR2/UiamBISaX
 hVBP96JH8sbBgw+40jmhsVgHprap11RblJq+L4bdAjCfRA1dgeIwE/w
X-Developer-Key: i=monish.chunara@oss.qualcomm.com; a=ed25519;
 pk=R2RFu13c+46gfzaTikqwEg+aoiYYnnwa2sLE2QOs+lY=
X-Proofpoint-GUID: 4GFy_s_VikV1TnPYAanaCEjRCZCYSanq
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI2MDA3OCBTYWx0ZWRfX9ia6CzmLsChn
 PCMZMVTrSLS2X9OH7cTKaNjBpew7bBxQ7bMoUjn65WsyjyckTjsroBOGPfdhLBdnpVPfH7Nsa87
 8m0f7oImQmaDTRtzvAA2rxQ+HNiq/k7YKl/uGR1j7DL6LZK3kKmrxRnbWSGXO9lSGGsjJyJUnXt
 IDBHdj9nPiNyq8msN6OfSriGi5CDsVXnToSu1xKIp1Gct9mZoWjvnarwtKZFEsHr+pARb+e6cEd
 hE/2QH/X7J/WJ3GQs6F+f/fFiAfE1BhJuSOhYEcACcfZRok2Vny4MK3JNYo9s36yMc+c9+eiXD2
 yc5S1qtYflKQSYTmbulpedPQ5zwfrhLonzaEjbm6DXlCBokMQdyZ0FJ8J33knaWm0xfkmwoxR+b
 EuBC2qcx79RO7FV/4KeujBU8HiHpe4TBhc4swZUpmGoZgFsCdSm279lEcRbTjLgyqJWZKVZMD0b
 Ro1D8CsOMznssXL6C3A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI2MDA3OCBTYWx0ZWRfXziPe+OQpZMhM
 X8Uh/yl1EzMqX6aYf9wRb7e+dfQ2lC9JtLGDZCX7Ba8MBdLNwt+FVRPtV4UeJ/wdPWOZApH8DEm
 L3jWuBjAIjlUJOK+BnJinrKo2MOEudk=
X-Proofpoint-ORIG-GUID: 4GFy_s_VikV1TnPYAanaCEjRCZCYSanq
X-Authority-Analysis: v=2.4 cv=G/OJgNk5 c=1 sm=1 tr=0 ts=6b3017e9 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=LY8UskAvO7GVwCLl8fAA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-26_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 impostorscore=0 spamscore=0 adultscore=0 clxscore=1015
 lowpriorityscore=0 suspectscore=0 phishscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612260078

From: Ram Prakash Gupta <quic_rampraka@quicinc.com>

Add sdhc dll-presets for qdu1000 target.

Signed-off-by: Ram Prakash Gupta <quic_rampraka@quicinc.com>
Co-developed-by: Monish Chunara <monish.chunara@oss.qualcomm.com>
Signed-off-by: Monish Chunara <monish.chunara@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/qdu1000.dtsi | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/qdu1000.dtsi b/arch/arm64/boot/dts/qcom/qdu1000.dtsi
index 30a18360ef2a..38c557bd2754 100644
--- a/arch/arm64/boot/dts/qcom/qdu1000.dtsi
+++ b/arch/arm64/boot/dts/qcom/qdu1000.dtsi
@@ -913,8 +913,8 @@ sdhc: mmc@8804000 {
 
 			bus-width = <8>;
 
-			qcom,dll-config = <0x0007642c>;
-			qcom,ddr-config = <0x80040868>;
+			qcom,dll-presets = <0x000f64ec 0x0 0x01 0x2c010800 0x80040868>,
+					   <0x0007642c 0x0 0x10 0x2c010800 0x80040868>;
 
 			status = "disabled";
 

-- 
2.34.1

