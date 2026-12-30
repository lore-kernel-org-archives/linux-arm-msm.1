Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798613544;
	b=za+VG1E8g3nSzikta0a9Jwk2bCDZQOu/yGVHlFNJm4YDBpYPopNAulMhm+aDjFKelJ9H
	 hQZKPfqg4djCieXKmGJpeXumtUSL2yf5WK65vtGcZGvaQ7K7sd6ruLoU/If3b4oVVEYxA
	 UZFIKGgJjZM3Pzyw8QdAE51k910W3XUyDryXEuAoTB7OzJCwMEtaHm4A/Ej82VceGFlli
	 mEqGzZ8dRZPA0+Pf6LP3R+Kl29PJTDvEparzp6oz4Jchuhk+EBNJLVcE4Dt0nWocFX1Ay
	 WpO/GU2NEjFzR9NPoTzn45fqggiZik8wefD5SabXNpdIHI+DnEvvJ1X+KlsKT5ofE+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798613544;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=qWkCq/jQWbLW/a1SReo4NBIoRuMtpf24k03PBvqRFPc=;
	b=JLs44PGOZ2y1NWMXcm4aSzW/64atqS1h4Yt0pEJXwbWxp0VMq9/t6uP3nZktmKMhGB4/
	 aXKP0WXkOrZu6pEQE2/xNuo1qhSqYbpGlarxMQ7CpG2PK9iyq4BPBDptH8tUFHbWHonRC
	 XL8zRl5RI90zVr7+pQ+KbSYPC7N64dZe44K285fWC5Z740/KMT/qUHKh+qVK/HPqS8M+b
	 2CzuEFG8MRafv2Soy5z/VncaILowm4iMeguQYYsg8crFKeTjgy2MjR3zNB1OERgKTrTEB
	 1DuEnqiQwymqYfitJK5zA2Y3wbOZquuWK58HLpkSLN0h35eb248buZeAUYLFLIStTAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RMrVS0XR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ta57h19U;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28C49606A335
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 06:52:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28C49606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RMrVS0XR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ta57h19U
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU6aU7v4016941
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 06:52:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qWkCq/jQWbLW/a1SReo4NBIoRuMtpf24k03PBvqRFPc=; b=RMrVS0XR/tj45Opu
	2D9f4JhckBZur6DJbs4J0S0Gmy/PQaB7ZlqiPN30MJIpW8g3zXO/v3H7JrXPlUiG
	VSc2aN+xuwyjIj0WCo221FdRp+2HxCLdmN3Zc3G8ud5G5hjQ1E+FJ0UTJK8vux2v
	Dwk9qja+XIKF30I58j6e6hwW2knInFcMK7dy/nPH+IiV/6rfTUiqaNMDvrlIHmxj
	CngFEmMbNHzpZWOTSxTMY3MwPxu+0Zdrfo5dm13fctQ6olwvjkr9DsBpErm7Lq7u
	pHiPLYQRV4lDZUWed3b4zXix1OE48iFbjExS+WufAlwZWtcyg0S/FmPRC9lWR3ec
	EojqEw==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvmawhd5y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 06:52:23 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3bbd16f349aso5962572a91.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 22:52:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798613542; x=1799218342; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qWkCq/jQWbLW/a1SReo4NBIoRuMtpf24k03PBvqRFPc=;
        b=Ta57h19UAKgwgm9Zi1ZxTIAfEK29XX+3IlQFbHIT1M1805JrhnBNsvJMnCJMxlsW8T
         HlO2kT0ZMR4diX0k54itLciEeADwuc2S2RsKgcmZPl8odBO8HMaO50BllR2cXb5ygI8+
         WdC9etyUIe9e+1By+Aw4aC9Q2qMU1BJhv56fzH2NCZ/Z9D1ixFaj3RJHmNFA8Cy40b8/
         COUGUl3QZR2qG5MjeMh5ZUaOXkrEPkqB9V2EKLaw3xVWz7CoUoT8u3ZB6Hb+fJ8XsiC6
         kF9gpggBbOpmQVP3QGkFs9I4H9EpkdlLc8GqOYqzag0gWS9q27N8jWGzp4NbF3vf+WZr
         0PiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798613542; x=1799218342;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qWkCq/jQWbLW/a1SReo4NBIoRuMtpf24k03PBvqRFPc=;
        b=g8ysqDcZsaF93a/VvfuZyUvgshewRHT+S4mw+8NWXY0ZJFfRaQaLupGgETlVGAtABn
         9a6z4x5OjeNXJmPAsSigNCnGqtSyLXdzDlLD4ASJWrB9KYuxiP10Lww4AbkA1p7zr/5x
         bpOEz6os1n5njMDiKX6qWOh0AABfiqFQmR+IDs4GubfC0ivDTwos3dMsEjcnEgGpQBoy
         Jlzir66TZLUWgv2SE8JUFbsS8Vmu7ic51Nwnt5gXWdyKDvlSPBZ048/Wm6Mr7ARJ9oZL
         ZKFi334gySxOhp4ujSO5hdAinrt4MJe8rWiSXQP9v82lefL/8FXvFhLLc9x2rSeoHwDZ
         o7tQ==
X-Forwarded-Encrypted: i=1; AL+hErE1VIsipb8RvISpjpVA2W1TE7bB6Ais+HpvrGt6RR6kVBWbiYyMJipKb602VNukoJG2wBpeIw+WFmJ4qfuW@vger.kernel.org
X-Gm-Message-State: AB4q+uFIpd9yfmW8XNOKRFEIt5b+d0qiXHvrXbmcVDQB1hrDGJw5qBWx
	nU3+/Z413KLTHShUbmtxsAegXFRv7b0M5LVUXR8rzQ38iqphakffkO4Ju6LbAglOfEnIKOe90hX
	ovJ4Xmv2hrnJDw3cpikm0c3n9DkBo0Qk6xR4udOKyEX6pSDkuobntWp61Nj0QQQDe0PcA
X-Gm-Gg: AZFdTZd7HlV9CxyXaZMHC+CL1wAUvTMqQWZFL2jrByPbLW6V6Ln5M2V7NqmquLDKMZG
	oqJDKswWR1C6na+Qz7FKB1Wpt3YGpxGILL6dcVjBzWv9CY7WqumDxR1BNGe4ptyoy6FeztJJSdk
	TBH8b8oQNxt0nKEO0QQiMWhgqRl1eJT0ideRfkOCVzec/b1ACfV8fjNMnzn5yhrBPeUirW0B8/V
	j+3OFwgHTS77ESReleo5BJ+FijEC+k8RkIDXT9j1S3CLnhCrXgW7oYuOpv9B8rlHMS0AnOzCG1a
	WutU5D9tTQ49o5pC/qOxSCk4cnCggE3jEeolRZE2mWAdm2BEIWab86+2vmFsT5XM4aJ9O/phOgK
	acHbfC/vUFvpipeHxWXm4E/Ykum8bqH/BKNV5P9AP8TK5EowZnE51i6rcpJ+EIMn9BxP02I1syq
	Z75FcJ3QRFL9DwSfs2oQ==
X-Received: by 2002:a17:90b:564d:b0:3bb:8e76:56c3 with SMTP id 98e67ed59e1d1-3bbbb7b6ffdmr20546431a91.43.1798613542156;
        Tue, 29 Dec 2026 22:52:22 -0800 (PST)
X-Received: by 2002:a17:90b:564d:b0:3bb:8e76:56c3 with SMTP id 98e67ed59e1d1-3bbbb7b6ffdmr20546411a91.43.1798613541673;
        Tue, 29 Dec 2026 22:52:21 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7c841951sm51135838a91.14.2026.12.29.22.52.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 22:52:21 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 12:22:11 +0530
Subject: [PATCH v3 1/2] arm64: defconfig: Enable Novatek NT37802 panel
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
Message-Id: <20261230-b4-jshekhar-maili-dcp-enable-v3-1-eef0f904c981@oss.qualcomm.com>
References: <20261230-b4-jshekhar-maili-dcp-enable-v3-0-eef0f904c981@oss.qualcomm.com>
In-Reply-To: <20261230-b4-jshekhar-maili-dcp-enable-v3-0-eef0f904c981@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798613534; l=738;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=AyixnO+xCq9zQQAlD7IlS16+W8Hm+p5fFlSZ89F/5F0=;
 b=7oofGKzTmn4EeloZZJluvi8+m0TS9TTQoKbE9Zpd9/J172+gvflDRP3D8OI5wutqk3RMwTsGs
 dtiWSzVzgMiC24nYLL0qq5lue0uQbvfqUvWQ/RlvPCA6CvkUCPc3Pg1
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-GUID: vAyERIIDUKWnqeT--GMA647w8izo-_im
X-Proofpoint-ORIG-GUID: vAyERIIDUKWnqeT--GMA647w8izo-_im
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAyNyBTYWx0ZWRfX9HDgS4d3+VGe
 mfMLt422UfYujSmPNyDjhdbujTcnJi2JrMgen7Ss5WTc32lPg0h/DXIdxquq5DGURSujRibMlJa
 YzqqAW2xrWXpCQgj0w58jlnZ6wZB89c=
X-Authority-Analysis: v=2.4 cv=I+/w19gg c=1 sm=1 tr=0 ts=6b34aa27 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=XSeZUAT1QIYi88P3lk0A:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAyNyBTYWx0ZWRfXyrNHcoH4GHQu
 BRBviGdKa6uAhWJOhUn0L62UH0+NbsIt+MFUyATNJn2YOkKKIiQPbEbJ3FDqx8T4tXPbhM539Lt
 W4A2WULd3eY/oB7imxfipgis07xbJvR11VSAoFdCNVfu/ieOtsP5oHG/SGm4rT+xZkuJ66NZ26g
 WMu2i4+VhzdRTU0vk197rQSyqwNrSI/QYgxGku+SyUdmdx6AHXvAy2OkEEAzV1E7uo+2WRj/sUO
 JcyI2sJyjna6OpLm7HjlPiopPzbIxOrRRMudrUlt8ipXbd3mg1U+5rbY01PQhQU2yd/xoEZzFLU
 ehaK22OETAn8JAbyJ5Dm+E5cWAAUeDf1gdpK6pKsfXGaxDm08h2l42RMaDQfwKZSPf1m57YKpKT
 5yqf9Eibe7Vz7uPjKcZ2qQD8eAR5Czkd2Q0RBJmWaqVjoeCfYlCY4inf61vfp4pvGiRq5oxHNMj
 OmRZTBBS51+y18DmMrA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_01,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 malwarescore=0 suspectscore=0 phishscore=0
 lowpriorityscore=0 impostorscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612300027

Enable the Novatek NT37802 panel driver as a module in arm64
defconfig.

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

