Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798095804;
	b=SnJhSwIh+p9muJI2k6MrU65+ayi0cGMMSFQkCkYAoAC5DwcFVplQip2Bd8uOEMTPIiG6
	 FO6mIKDag02HfJwgR+sMs244ZtPIyZc8ggUAwHqtrPXMd6DNYI62BvqKN4QB8MTyC1d4f
	 Nra8zVRUbOEmtDpb0He+8eH1liEE+qse1eoP29rsoPESIeQM/wQOvZ5Vey9hkBpo8mm3V
	 VfiSSnHMpmUk4EUvzDE1Ic88BR14fR15EOBAdmYwO1bFax40prYuGfzpPqdBvrvH6jAaa
	 V96b17qycocKyq/+mKX5Ccoc9wHaGMBTcBOwLHjh6k8KoXzw0vJCNUCqTfsRncbHDOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798095804;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=IeQnP/flilVx0OKpJwwnx6T2n3kQhvkl5kvgRPRIlW0=;
	b=I2uJl/xkASdARQ9d4S/Vvm3NE6kFFcOLYNRGSYgkywlPgnZAPwPjr1xfCqNXjcKWqZhf
	 Zd3RhfdQyE3kY7q2xsp7wxzpiYO6FuxDoE+uIRRzhitZ9HezKLD3nRdErsd9GzNxMy2ba
	 8XlSjh+e3wci3vNIrgPCMRqkfSPanPVV+a1LGpYcRcd+6JOGqzrXInQjMlK/R8vOf6UEb
	 ljmVwrmDiedYR6zaFLyK69bmm6scqtJCQWpca1J+szsQzUgmoMVVJIQGa2sjLQac07uGp
	 lif/bsvUml2wTBH1nj2PgfK4AFFXTPxPbKjO+cB9kL76Z72mpitKx1oUUn+U/bSAHtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PKKCWnvE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="NrbWp/Fi";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B42C1606A322
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 07:03:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B42C1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PKKCWnvE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NrbWp/Fi
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5STni3660805
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 07:03:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	IeQnP/flilVx0OKpJwwnx6T2n3kQhvkl5kvgRPRIlW0=; b=PKKCWnvEK5kTica4
	4Z+maBh060MtkIt9kAfcFgCX0Qs8jLLVdpi1MWRfA5T3fbwoxvKClqFQ3uZwmr4l
	nCYNqJvWUwQlBxz2Z1t2MLbC7tPR/T/6TADWyfuiYu3OgYdbSgsCe0DIvO2+4Qhc
	hRxdlEznDedU0Eo2maJApwzV1VP8uwu4v8BN2OVzBP/uIev9oxVAPJIIGJ+dhJa/
	gjgvlRNnYs36L6pZHQ1OMSEtp2EAe4gZi/odDZlBz1e4bEuMdQcnrT7GTa8/+DzB
	p0pgl+VspHQhoq2jHB1a7yAlvNRYQyBfHGy/krLOrkhtpgsDogYGMzzpaFGG/nWn
	JpvqZA==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrbcekmuh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 07:03:23 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f747a69ac6so21376325ad.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 23:03:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798095802; x=1798700602; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IeQnP/flilVx0OKpJwwnx6T2n3kQhvkl5kvgRPRIlW0=;
        b=NrbWp/FiMsQlny++6HZof/zvxoi4tE7gxJ6JCKoa0F2LZFuBXdVl60Xmz1cg+SeIYy
         JoFqumnvTB/2GGP/S6C9VzPWfhtj6ymfRapAbfNuMEQpqn+6jKzndrSt4udAnmIXl1Fe
         WyX7h9671sIo+edjBlJUK3UHY3wihiXU5c4M3PozXAh4m/YNis166abN2LMtTpZ/ujMD
         JtMs1jjohaxaF8Jp+Ft8J9g09FPOzj1fE2Splo9QNzbWb70zKO/JonsCAS7WJAEHbm86
         v2hv+atMttgbpvK0p0PerlzpM05HnxjlKQazE9oPTneIRDRguXLEIDe5QbYe6CswU9u+
         Pe4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798095802; x=1798700602;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IeQnP/flilVx0OKpJwwnx6T2n3kQhvkl5kvgRPRIlW0=;
        b=E3MR0DNEdypUELu9zURba9nrcfOComvDKZ1BptdA5AhiwMHEZc+UFZn9HtHaYokr6r
         SSjwNp3KN6hav+U8W/mrqFrSv//WvdE6bCJa8lRXI9dwY8R5KjX/NoGo/tNheR5r6LXL
         pyAOKg4Upn6YIn/F4dtDVPkTNoNpnE4XJX4HNxaNOfA/ZsZmmeT3gdcWrvIbCPyTTUOJ
         PYmlVA1jyoM/0xnqWGKjolgaj6GS2hUT+0DsuGMYfg3m/QhqyAnVjQn5WSx8xn5vY0+b
         gVl07YU8rbRwlmhm0/X1P+86H+zoImmsFNatakK29HGGhv2COaJEZNual34kq7ZckDI9
         9nqA==
X-Forwarded-Encrypted: i=1; AL+hErHGTg8EkA9zaxI+ajjdM15e8JzaqMki4dWtIogYy3UD1TPuIzsDpZ+NffuFB2pnJ6agOvxhRLKuRabHILBI@vger.kernel.org
X-Gm-Message-State: AB4q+uHe48WisLry12UG90wdfrOVrBG1JTM31GnyXasA/nZ754O1l50w
	cDQE5kGIfuHlSqvjQluxuUzDTLAJOM1oAnS7xxCe2yT0ATPN7vadMIwnoT+2R02mI5VY3mdRHmB
	ml2H1HhyAA1vyN7cYsW4w/fPS1vsdxfSwnWvb2qKehZwDU4L/VRoMXrWDHsyTVhDB1elx
X-Gm-Gg: AZFdTZeklLII65J0iEhNIZBnajcEypjALlUKsfYQfThHRxBogJI7bRmpq3/i2xqZwTK
	i8wpmhNBMCt5C8u6eTtYa796f1QQLfcSrxsUJhU8xXcz2lZeWW9bTTh21AXOR69F+JvACfkM8pq
	zib/w5Th7MxlFUPxIyJX9us5Hz03GI3Xe/eHwbsM9Ric8YfwIOB3mlDlWV6Xsq2RhUb73cwdVUs
	KCjFPGr+7oV1MQB+hue4AJLVdY65c3QxuTzcMR7/Fm3tQi/khcXwbbKP34U7R3heTYOouWUewoV
	WRlKkK07mJINkL9toUc/V8coEd6xysTsmkD5DeNOx4jai1wED6yPKa2Cne/6hzc2FsfmX8mFKYA
	SC223tyKJPqizSj7wftk8+dyn+Us/WRCIM+Fg72oEkiIgz6MVDq8MMzmjnncO7CLBbXRlncXRta
	tx8aYcRtTn/2jPSO2HN6Y=
X-Received: by 2002:a17:903:244f:b0:2f5:3650:b60b with SMTP id d9443c01a7336-2f772325ebdmr73471025ad.26.1798095802420;
        Wed, 23 Dec 2026 23:03:22 -0800 (PST)
X-Received: by 2002:a17:903:244f:b0:2f5:3650:b60b with SMTP id d9443c01a7336-2f772325ebdmr73470735ad.26.1798095801911;
        Wed, 23 Dec 2026 23:03:21 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5963a6ff9sm105701325ad.23.2026.12.23.23.03.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:03:21 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 12:33:04 +0530
Subject: [PATCH v2 1/2] arm64: defconfig: Enable Novatek NT37802 panel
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
Message-Id: <20261224-b4-jshekhar-maili-dcp-enable-v2-1-f984855a485d@oss.qualcomm.com>
References: <20261224-b4-jshekhar-maili-dcp-enable-v2-0-f984855a485d@oss.qualcomm.com>
In-Reply-To: <20261224-b4-jshekhar-maili-dcp-enable-v2-0-f984855a485d@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798095794; l=775;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=NzjA1fmjCIrRuSbANTucoxH9WjvESyc9Eu5o83u/ZgY=;
 b=LkHMm1Gmh6HwdvQ+DmKZGEBM4T0/cB0DMPR08KsuffbNWtHXtt/GCesCW9puy8RqB1DOx1iI1
 hOxNNa/u/pJCpHro6XUSo0I9C8UZPKnR2HpxeMFqAj19iandSl0IBj7
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Authority-Analysis: v=2.4 cv=Jb0pPkKV c=1 sm=1 tr=0 ts=6b2cc3bb cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=XSeZUAT1QIYi88P3lk0A:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-ORIG-GUID: LAzsAQ1lbLykVNuRHLKN5SL_iNJLMT46
X-Proofpoint-GUID: LAzsAQ1lbLykVNuRHLKN5SL_iNJLMT46
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAyNyBTYWx0ZWRfX/wpNnBPxdrjL
 3t1AhBtcb1TayHAx9MQwnJgMELVsmWW+03/u9JvZpkTs4hDqX9YNhhNSphHLE/V0OqMMoimjUHT
 uhseIa3i9ZnCEByxCaAMWPi2A99K2ak=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAyNyBTYWx0ZWRfXwRA/nHeVuMx2
 pO2RQG1TmD61G6pKReKAQUXvvF9nmcvtiH8dnmLgoJWhaJ93lTWW+hBhvob6pln/iyFBQiW+/3C
 kPqQKIvI+yic9WLps/8i9LnKYN2nUdhYgkv63GB/uVXaULo08bFPqwlEv10bQX1RCmdrssDqUNp
 DIUfBjL7H6d2W2hR1tbTqDPxiKpN5ga4w0nN9+/iTWU5DiDw/QN2SI29i2BDwM7DlZNfe128bjo
 O4XOAhNeEbgBkHvBm/Gwc+Y3Q1mqAhgugmLn1WGzCdqJTkAxs5Cb709IVCCCigsB67WO90uz7Mw
 C9iAuU2z5ooLSAp3ukMYYNshvHGs7rhNwENbQcuHU88bLrIe4AKvQUuShszL38CFM+SpmTji8ht
 X9XV+9KBngGbsIZNPvcbMVJ8hxU8t+EfnSC/CsATdh6FobXSM2yzuSjl8YlEH44dsw2Fcl5BGCr
 OM6ApTsHHP6t7o1pd9Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 phishscore=0 spamscore=0 priorityscore=1501
 suspectscore=0 bulkscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240027

Enable the Novatek NT37802 panel driver as a module in arm64
defconfig for use by the Maili MTP DCP display.

Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
---
 arch/arm64/configs/defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index 40202afc5e83..7cbacfb965a2 100644
--- a/arch/arm64/configs/defconfig
+++ b/arch/arm64/configs/defconfig
@@ -1048,6 +1048,7 @@ CONFIG_DRM_PANEL_NOVATEK_NT36672A=m
 CONFIG_DRM_PANEL_NOVATEK_NT36672E=m
 CONFIG_DRM_PANEL_NOVATEK_NT37705=m
 CONFIG_DRM_PANEL_NOVATEK_NT37801=m
+CONFIG_DRM_PANEL_NOVATEK_NT37802=m
 CONFIG_DRM_PANEL_RAYDIUM_RM67191=m
 CONFIG_DRM_PANEL_RAYDIUM_RM692E5=m
 CONFIG_DRM_PANEL_RENESAS_R63419=m

-- 
2.43.0

