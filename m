Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796289012;
	b=So4l4TKKpGANrQ7G9sUCie25VD5SpTYyTr3giuRgRibsIcaT/wu9eC3HAegX+8MY2Bfq
	 zgCePk+G4ftTW7ysx6+QUY/t9sCX0UUt7qqlLsaXD08MtaK3r+5iQ6Dqzd8NxHfF2Y2OF
	 tjR7BNb/9G/2IBnQTVoqHA1J9nPOL3bSdUplAIIpIyExbLRsL4s8rRQZpjDyfjCbZsdJX
	 vnRjfm4wfQzvsM1hTx42Ue38MjisvKZjcaPXxqQKe2JOP+LpwVircomE75/0ahNVF00W+
	 FsgftL1i5Wfext65PvLMIP5cHtBgf7JpXZSu5Iz5Oq2QvCdvDdndS0elh7ncqjIzNuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796289012;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=hSK6vOEIDS1W5ePbT70KzGFmAukg5V2DZCnrwDBG2ak=;
	b=GiXTTDiGqeMDSU4XJmZhzROwX2D9Euv5F/SqmyR5qRoip7MlWRyh1chbAuPTIg0FTohD
	 Zb9ZG4p7Uz4nP7tBughkLoajGwmoAdhWIslXww6uWcTqxeDeBgga4DR9pdM+2iorkzXTb
	 3f4kEPBzXJdVMi14lMPMUSaIcBmKbf+Ouz0sIp6tDwDLr1v9TaabZsx4Zi4lhRFDc8f9F
	 yNPqdML7x5bj8b2CjAiJgHLkOOHR1fMWqgMnMCxWgVsAOamkuZLzaMA+Zf+PoqJ98v3Ub
	 p8HzMV4Wq7IEJtu1n5m58x0uU37VIlhgcdIHsGUKd5CrHeSVzqQkDT01uQ5AHd3zutA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bzFPekYU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b3gK0MER;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48C45606A32C
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 09:10:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48C45606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bzFPekYU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b3gK0MER
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B36k8cD3897297
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 09:10:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hSK6vOEIDS1W5ePbT70KzGFmAukg5V2DZCnrwDBG2ak=; b=bzFPekYUGDFho0a6
	GVjUfuwJJTo/Zs6pI/WKYSpV5bexeobYcp5wV9vnWjv+L0F4bvLZC9sTKQQAd6ON
	GD4NVeT40Q+ws/GI2bL/29Y41vE6zH4/CTVHM3/zCSHWTTkytEpuWthk6mZ+nwx+
	HJW85Y2+tXjSxKnQ1bvTQxm3+DjGmemXoLK4oAeSt7PYmhiw7VZVlMSJHe0lc5XS
	JdP6GwgGq5d6q2QwYMgrphvmBNlXU+xHe0YHPlD88lyAbs4LPS00oWTDRLU365bQ
	IFKLyzEcGrGC5Yki2O2oByQIntRamj3vWlilFRVwbi2we/nOURytqbEUrnuvyVWl
	KSWmAA==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4janr741ek-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 09:10:10 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-99e0e774882so7375369241.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 01:10:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796289010; x=1796893810; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hSK6vOEIDS1W5ePbT70KzGFmAukg5V2DZCnrwDBG2ak=;
        b=b3gK0MERUW6bGRzQrkLZWY0aSJn5DCUGruoc2sfK0aL0TsUNzvSPBzVZYosRIKbp+H
         1POQ9TY2WBPy4c0d/ifKikq3/8dmd08g4WC5RniirE2xuEgbBAXNV2Gh4NhPsD1BxxWX
         OSZU5rDCBj4dYm1BdNq1JNIj54jvt5tRpnwCOveQ4Fc4NuzjSVwxB+sfx3NMyeLMY8r2
         PaOSmf65aLcZN5zxMUViErEZwnSfxyXvbBc5tg6OMQdZVTjIq0rDutiL2PLZvgV8PL4l
         xspL+Hk3JFwIvOfROemsM6nLRT6+hvfUahHgnWIDqqTTBi2xY4K2M3vdjAYws/30wAvk
         tPLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796289010; x=1796893810;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hSK6vOEIDS1W5ePbT70KzGFmAukg5V2DZCnrwDBG2ak=;
        b=gHQriC7CN1p2Fik1OwSBXFvhU7qMTVYx+7ig3BaLLItFhrjn38vlvnIOcDh9Afa55X
         ut0s/gq4zpX/uvzYnaNyuoQj0XEge5m3DC+eXRQGS4VUbYC/GTdD9rxMMRQyN5KYg3Ge
         WzyY/ZZSeKfeZQenJc4xce8C2wv76qWiCv8lTcNVwQtnZdV0sCBWygaAh8c9eE5otypV
         umJkuwMyniuF1J6JjG750MoNLbpNDlwb/M6mE9/ITrL5IO/BZGf1ZNOQoq4obnbPuK/P
         hlSz0VgzIcpiKhaW1eRU/4pmEspDOnUE+D4bH6NsY5hHQ3IDc5u3IV8S0r3O6QoW5X7W
         rhdA==
X-Gm-Message-State: APuU4Z8+YABBLt5TT6ycMKwmzvIEl30mHwW3OsbBlNDxMrgEdCr/+P6u
	h3aKFBViFJ5Gi527KL0mpicW8fA2R+uMFD5ob+wP+S478zHDtFxRDRIPk8fqbn0N17TcCwSnRoO
	j/thInGeZmdjaqu1xFIXYHrl2EiQBTrDDdKk/IWb1E6S7TQykOOWgTddkDinRLOWY2UCjCvKsLT
	sehP4=
X-Gm-Gg: AZFdTZeoRQUrTnDTygnxTraqmNGxj2PBCh6lMq/ic9EqCWxgNdRIZrguK4Wy7n1xBIv
	41ikTcF7P5gpr0y2chjmnY7037K/mKYDqSM9bCX5HkYporlRyLlwZgssufl0k3S9Ovc709GGjvA
	tuZRKLK0qYkovC8InwwXC/9x+Izx4LoUWwmN9WopWtJKzB759IYC/1ojdDtU2DjflppO0yIzAoR
	YhLJJir/P4u/fBChEEQkd0J+5EB0inklyMmljZLkbdg6CexBevFZCNKWF+t13zgS/5s85LEf7tz
	67Op548hgAkvc5gLBtwLC4NxgMuo3Wa23LHEs/BUGenYYpm0PDAKc4BWYvbFO6lfJIHLj2w7UtD
	O/3vAZ7iqXEHKIuPouOO+3KoFxeM4SxhUA5NpR1/vZEsFvYx78wqgnV8LJAgNpngjoKljUE2Ok4
	1FH0qWnHctQ0rDNYQ3Efk746crzE+CPA5B0MBC52/3JA==
X-Received: by 2002:a05:6102:548a:b0:7d0:5688:f4fd with SMTP id ada2fe7eead31-7d739440c46mr28161000137.17.1796289010237;
        Thu, 03 Dec 2026 01:10:10 -0800 (PST)
X-Received: by 2002:a05:620a:f04:b0:939:6de6:9518 with SMTP id af79cd13be357-949ba9dcc43mr8163353185a.47.1796288647682;
        Thu, 03 Dec 2026 01:04:07 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb0315f4sm3269588685a.3.2026.12.03.01.04.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 01:04:07 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 17:03:36 +0800
Subject: [PATCH v2 2/4] clk: qcom: camcc-eliza: Declare icc path dependency
 for TITAN_TOP_GDSC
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
Message-Id: <20261203-camcc-fix-v2-2-9c7616480ce9@oss.qualcomm.com>
References: <20261203-camcc-fix-v2-0-9c7616480ce9@oss.qualcomm.com>
In-Reply-To: <20261203-camcc-fix-v2-0-9c7616480ce9@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796288627; l=1349;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=fBX0BVvUrTuQB5+wGVCoYOn8ovz/Wko/EuYXZhVuvTE=;
 b=k/42xavLKgkMx91Pu25imaF+AvOlodGaRcGrv5BX1ZVNpH3Lrz5FMEVHPVYzTjdRrg+gC4BAU
 QWWELczAvp0CFpjRIsap4s5/L2/NOeY8cgX1F5oUciVyA1LzIgGgCEB
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAzNiBTYWx0ZWRfX4kqSencQA3ge
 AumDwFTsLDOgfOV8CjrcF0rB/3dwVr+dAHRG4s5SKKXq1ELiuTlIPriYOurDgOQ/kJ5vw6SeHZK
 HiDn1V4SPHwjkclIssGSopGiwQGwxoE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAzNiBTYWx0ZWRfX4A9brFrXj+/E
 Qk+4+TY+oKY8d4mYv4gRh3Ood6AGJEOPFoDNnAvXiB+Gj8kkYL13KQo6spT+HwF57DgfUlrjeJw
 4kNAQcxUsVQwV1CFMJy/1JQ76IxtqOHquItrEkdWBBJp+oIrFs7fht0gkVacNXpwxy5D08B+jE/
 JsHf1vAp3zRIhc86k7XORYHnDuL/wEQ8CIoFxnR9dGZ6ADHo1SJ8/S/PqorqILVY160ez1MNMm5
 gyMComYhuEJG4v2d8rV9JaME58XvnnH7L7eU/wZ1HwTSSFBRHLJX3ofTP1K2e5ViD/x6mCq35J4
 eKnhBwX1+GGZALc0TIqkbft4wrLUMFBvdsZpqshGBZS+I2dM3oyKGYkrSb//aEJTu4NstbHzLlu
 JCFT8Zz90yPzSvDafssa4DhOnbkzz5Mj7rlfyk6nCXK8C1N+y4PVqtp4iqHXg3v9r0q25OQhF+c
 JD97FNOyaMLAtxLwnrg==
X-Proofpoint-ORIG-GUID: 3fbY7wNc39SZQKyyNqc0DrPDgIrQvRVt
X-Proofpoint-GUID: 3fbY7wNc39SZQKyyNqc0DrPDgIrQvRVt
X-Authority-Analysis: v=2.4 cv=fYY4WEQF c=1 sm=1 tr=0 ts=6b1131f3 cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=schgL9W0h6o9fvJNLFgA:9 a=QEXdDO2ut3YA:10
 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 bulkscore=0 malwarescore=0 lowpriorityscore=0
 priorityscore=1501 suspectscore=0 spamscore=0 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030036

The TITAN_TOP GDSC hosts the camera NoC (camnoc). If MMNOC is left
without any client vote while TITAN_TOP is still on, MMNOC attempts a
power collapse while camnoc may still be active (QACTIVE high). The
power collapse then gets stuck, and so does the MMNOC BCM, so any later
bandwidth request through it times out in RPMh:

  Error sending AMC RPMH requests (-110)

Declare the interconnect path for TITAN_TOP_GDSC, so that MMNOC is kept
voted for as long as the GDSC is on.

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
---
 drivers/clk/qcom/camcc-eliza.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/clk/qcom/camcc-eliza.c b/drivers/clk/qcom/camcc-eliza.c
index 7348f4dde65aeacc27182a926a8c0e5b88eacd74..389fb580985ea8b667ab8cc41c6675c0d9057a42 100644
--- a/drivers/clk/qcom/camcc-eliza.c
+++ b/drivers/clk/qcom/camcc-eliza.c
@@ -27,6 +27,10 @@ enum {
 	DT_AHB_CLK,
 };
 
+enum {
+	DT_ICC_TOP_GDSC,
+};
+
 enum {
 	P_BI_TCXO,
 	P_CAM_CC_PLL0_OUT_EVEN,
@@ -2526,6 +2530,8 @@ static struct gdsc cam_cc_titan_top_gdsc = {
 	},
 	.pwrsts = PWRSTS_OFF_ON,
 	.flags = POLL_CFG_GDSCR | RETAIN_FF_ENABLE,
+	.needs_icc = true,
+	.icc_path_index = DT_ICC_TOP_GDSC,
 };
 
 static struct gdsc cam_cc_ipe_0_gdsc = {

-- 
2.34.1

