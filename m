Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797835551;
	b=t+9eFmCYRV4Du7MvcIusZxc6+/fHiTs18EZnbd9QpdcwvYblSMg2vU/m4jkMrrBJV9qP
	 LRB82krHJuPt37z0VOS5ufVEZY5j7FWNQ7fPAvutAxST6YBHP5OsehXpzYG/tkV9LvG7M
	 Qll/KLlybMi/5U4UFCFGoNvcQTBZQjvgZNUSlpn+Sv/aDkXSVlO7wWyYp96HSj5SLdYQ9
	 1lHf3YhZ/o+F0OBLQ5FnmStTAkfo2cDr8IkgFBDYmB/lJ4x3yt8Cctb3vW/lE8zqu8Dc+
	 TO9AkloDIgc4uTbXu1zgm85j0wXPbxVr2gwg0FO5HHjf+pczWnA6CnTgGoLb53DEmtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797835551;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=AlevnnfELV5gtnhT/bUvZsO8NGiIZMa13JHWWNcAut4=;
	b=K/eG0I3PFAFfFwUsybtt7y286gw5sc3R2SIg22kVNOxMMmT7/1p6FWQzKk3ZzmgaxbEr
	 YZaf4p/YO1Jd1LXC5SqwHxk8h84rnzvZLVMeXyOMpsl72lD6Zs9SNlAcC7yVK1iwtoGG9
	 mNEXz0EuID35PPUC6wjTCXypUpZXGJEljUS7ereNlACsJZlI2PUoc3nmSJCo4kcr+Jic6
	 ZM02Af4JiNVghfq3ZEj5+FBRkgAvNNl0Yh+O6CDylXp27ZcJgtWMElJWFLv5WofvLLW8+
	 1Xtc1PtYoaTjr6wTrtVEJB1NqR39L5ltL/zty6nlU+GnmqOn1iBz9Yd1gL4LyJaVtWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZQBvmWR8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i0KuxJbx;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BD5F606A33A
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 06:45:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BD5F606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZQBvmWR8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i0KuxJbx
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL4alvn2525192
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 06:45:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	AlevnnfELV5gtnhT/bUvZsO8NGiIZMa13JHWWNcAut4=; b=ZQBvmWR8wosB/axV
	Y8AvwmZsdcIJADtZzT7B4bwL4gjrCtz52mSHgM8YKzUXc5fzYkG60feEghugcDRB
	tOOsFebmmzbqjMsGEPfJmv26OxxRmNxU06uuBuTGqACaZvVOm2s17Un6dPhdhZ2k
	aPsPBm4CtAGP0e/99N/D/RqI0vayxKdMJg/r6BA7EDsbcamBs/5aGA7QU6WiGl5K
	iIrLuc25r6+ZxrSqR5SuSAA4SY428jOst9cQsp2sZlC4+bYC9p1hdJiqi/qnUm3i
	DSnZeavD0NyCTOfKFa8M4j1X/EZdyHl7OS0Dn+ZGroomJ7nMgPnIMZ3jez/JZ3+4
	xZ4RMw==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnh8hw2r0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 06:45:48 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1c04a487203so7219873c88.1
        for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 22:45:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797835548; x=1798440348; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AlevnnfELV5gtnhT/bUvZsO8NGiIZMa13JHWWNcAut4=;
        b=i0KuxJbxFMv1obAJsfPpp++yrWwboHHyoWTRmHQP6rcKtNoonVEY+80SgOedcgyY/g
         Xz6D+uxfAjAxYTpFQ+T0Dmfw/lFyq6PdNV5IUMmKYe9en1+Zr29b/Cs4oKv1+CCLPURz
         r+VhsN3l4kKHUX6wlCfHb37cDqOuguonq4spwjSpifDgtT6u0mWlNylQbE62PQBqtGB0
         8OUaGGtnyKymhi1MBXcyi5Q0wHt/zYcz7B97Fb/1tlF7qxAzIpSHI81sstZqcIH/11Wp
         rDmkyxuefpmp/T+IFiZJ6tRwNU8IeCfmhSjmWqmVteMyAvXFC9V1+OxcI1Nb8quiBxpu
         wduQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797835548; x=1798440348;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AlevnnfELV5gtnhT/bUvZsO8NGiIZMa13JHWWNcAut4=;
        b=UrrUhnpBA0Kh3XXDp989zZqwq08XIFpyZu0rfxobQj9sAuNBdRnK2ZOsn7FoiN5eB+
         VNUeTb+2FU5LB30Bta5AQ5ECft2/A+Tuwr92zvwtu/L04twuQgtl8+/dtDf1bh98cDuq
         LIThPoPE5AQd0itYM+5LNkjPIiWxkFkGZQCwqoV8/Z7IvA3Ewdo8hsapkPI6AFoIKE5Q
         jmuE9yIBBNp8t2LbUigH7i+MRE+2FN9K0xFeHk8T+FKsNdl4Nl5gyxnx9f37j4xdcVIM
         OBrSGEHWmSChvHhIBvcR+A74yrNWWSPI+dG+9b+eDfgu9WQPG2btiD6eGPkDR6Sosgdd
         yAxQ==
X-Forwarded-Encrypted: i=1; AL+hErFvxtHeUQQB1vXb8R/fswqzKMA4KIfnigf9JDC/tv+M7Y5n5g31HwYrxSNY2ZyhZH3dOAwp22af7j6IlR2t@vger.kernel.org
X-Gm-Message-State: AB4q+uHJYyLI3TRbFrfAeV64JmjXqqMwHAVZ36MWNkRvr/UQAtqtS6dQ
	hWIXE3xFqMaJVQSosScdZcMPOXIE7IS7NLdf6kC/8KERYkHGSqk/QUif5OBGrpjem1x4G/XcQlU
	8VcN3LLdMfXLYvrNONp+dQjGFOc3HXGjmd65Nmw2Wha8NM04oUeGBnfkdbUtJWXgCFsbg
X-Gm-Gg: AZFdTZcRcqKfQV09yBBrMp24U/uFY6OpKH9mVNii5dZf5hu9wtw72pnYN8OaULV78Qk
	cVGF7vufYt60MKB48H1AMfyGZsw0l/aTj0KULKwKn8tYVOmVTnn03rrkEHhCCktT9URWVKDxVTl
	dpC3x0Km0st/iDLjIshSHh3NiCT4IlniOxLcgY8mS6Fc4OtyKomjF5toiph3TjEB6U41UY939g/
	Vjgh5iOK292ej9rlTuH2cB0hrj3xq/qW/zPNVPwicc2nBdzOyp6xzubRoKVwix8pc+gm+rDqCi1
	ji89wJGFP5XiF1spu5fmz4ryfxpFu4gXlORhU7v26Z+dyuZyN1zptitCnQS8R4Ju0ybHModpjnv
	0+ZGVCqRt1NTzqQyKOrSUxFGI+LJzsSnizN/21fxiCDw7tK2L6aI21m2btEv46Qmx6V5280e6sm
	SNLOoq2pzNc6wgwT8uo5gSAdBR0X3A8FPawh9H/UZM8HAY3rowU97VBg6lFIYUKvqfsSMcfLLn6
	Wq9OhSuhQz9ymOlsQ==
X-Received: by 2002:a05:693c:2387:20b0:38a:a6c8:e5d with SMTP id 5a478bee46e88-38aa6c81094mr4800648eec.3.1797835547834;
        Sun, 20 Dec 2026 22:45:47 -0800 (PST)
X-Received: by 2002:a05:693c:2387:20b0:38a:a6c8:e5d with SMTP id 5a478bee46e88-38aa6c81094mr4800636eec.3.1797835547383;
        Sun, 20 Dec 2026 22:45:47 -0800 (PST)
Received: from hu-varada-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3376d4sm22860092eec.13.2026.12.20.22.45.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:45:47 -0800 (PST)
From: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 12:15:29 +0530
Subject: [PATCH v4 1/3] dt-bindings: interconnect: Add Qualcomm ipq5210
 support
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
Message-Id: <20261221-icc-v4-1-51f95f1f668a@oss.qualcomm.com>
References: <20261221-icc-v4-0-51f95f1f668a@oss.qualcomm.com>
In-Reply-To: <20261221-icc-v4-0-51f95f1f668a@oss.qualcomm.com>
To: Georgi Djakov <djakov@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org,
        Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-GUID: QqjQZ0yuXnwJSVuo4oA_6a-12qK-Ip3V
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxOCBTYWx0ZWRfXxDeGJsEb9cgb
 6Q/95BYtXTOAXGCtvSiBb3aLfab8Mg+XNjrD+cJwCiaEsXI2PnBwS42i3ZN7gJMvPdhvu192kO+
 eDE1dwUt3pYoMnJI96oQIIzMwiXSnSI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxOCBTYWx0ZWRfX6eNfn3HGkZbt
 kx806USvWKqHaC7DR6pUFNVrZqGuaKGD9+FKz2cRVk/9GgHappgkY+YRNXx8t9HQefHmU2Kbc85
 gik/gDpcBrvMGdPHjqYjNaWWcM5o1FterFfIGOZGEP73an00btChyBCPbknNjSnMXFsPfWYh6lP
 kahbUsbh7Nd9dvB32rsl5PSnuoAviQqO7zmcVEEJN4kFIwdqLqnTbd+kh9Zo8yXNDSPWAmLnoKY
 PwcNgWJS5QGG6WzOZkd0jppBhjHZJj9NcdB4bq5tVWS6f3XIZHcVzrkzO2t/pQhdaQZrJFA6kf2
 mLKWV14mn9sPNIKRTq9Xk7MsBXp+mYktdEHZ6tE4yTsMORbGSLmBhPViazNSKSO1ecRRzI/27KW
 JGy7LkgynBoE8Bwm3/RU5aAB41o/9WxUsvHmb+N7w6OIRz09AoLDNxAWj7sPpU7v7AsSrRfDz0p
 kTj3yuG3s0mdlqBddNw==
X-Authority-Analysis: v=2.4 cv=c7w+0h9l c=1 sm=1 tr=0 ts=6b28cb1c cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=LXs94aH5GLyjx-_FEpEA:9 a=QEXdDO2ut3YA:10
 a=Kq8ClHjjuc5pcCNDwlU0:22
X-Proofpoint-ORIG-GUID: QqjQZ0yuXnwJSVuo4oA_6a-12qK-Ip3V
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 bulkscore=0 spamscore=0 suspectscore=0
 impostorscore=0 phishscore=0 priorityscore=1501 malwarescore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210018

Add master/slave ids for Qualcomm ipq5210 Network-On-Chip
interfaces. This will be used by the gcc-ipq5210 driver
for providing interconnect services using the icc-clk framework.

Acked-by: Georgi Djakov <djakov@kernel.org>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
---
 include/dt-bindings/interconnect/qcom,ipq5210.h | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/include/dt-bindings/interconnect/qcom,ipq5210.h b/include/dt-bindings/interconnect/qcom,ipq5210.h
index 44f8d35a372a..370d7dc7ceb3 100644
--- a/include/dt-bindings/interconnect/qcom,ipq5210.h
+++ b/include/dt-bindings/interconnect/qcom,ipq5210.h
@@ -15,4 +15,15 @@
 #define MASTER_NSSNOC_EIP		6
 #define SLAVE_NSSNOC_EIP		7
 
+#define MASTER_CNOC_PCIE0	0
+#define SLAVE_CNOC_PCIE0	1
+#define MASTER_CNOC_PCIE1	2
+#define SLAVE_CNOC_PCIE1	3
+#define MASTER_SNOC_PCIE0	4
+#define SLAVE_SNOC_PCIE0	5
+#define MASTER_SNOC_PCIE1	6
+#define SLAVE_SNOC_PCIE1	7
+#define MASTER_USB		8
+#define SLAVE_USB		9
+
 #endif /* INTERCONNECT_QCOM_IPQ5210_H */

-- 
2.34.1

