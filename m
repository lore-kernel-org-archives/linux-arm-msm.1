Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796140087;
	b=HWAmaGD9FShJj5CzsBfnuDa5zPrj744eLAWqcrvZbUEX4DY7iLjygYh4c+OjqGXx/Nxt
	 EpRfmL0QLP9oj8yM4RE/WeDqzIV750TaFvuzEgh57MooTrwMqHthSpgzEzMOkpO/uUDFF
	 lqCdhGX5U8yWl7VY4lZmMpVsoay2PTpSNtMUkOVA3/57OWMZ/pgStRjoa3tOqET2+5SFn
	 VM55/FRCYVKMc4Az3usBIPHnN1Lu/LXXqmTSm+q/Usug6Ljl/S8Uarzavo8C6MG6G8kFx
	 OHlbfX/+g4epouOVp6qOZTGUCUH2MHGfxcIQg/K5y5fnLX5d9uzqk8G4Q73i4IO8XAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796140087;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=0QZ/NhNToneB6ti0ZMHMyp8ux0fRS8yavTbhXaZw+do=;
	b=JvHzHcVdat3Sw/pZG4DzUM4GPiT/mUvHITBAi+t9Xf1rjOLkSrzkG0p/bk5VtkFnavsL
	 DDKJ9OeoIhl/6gUD1lBXv8aXhHe+MwO9jLf7y/NdzZy+P9FfMY0DckpxIQlT/FqB4S0x/
	 AI+HndqYkRE28r5PDhHKWjcOw9UBCzTK5kTkp/UuszAdjGAAGpi20f4oqo6dOTwloiQ4K
	 qFfPHLcTdLY04DXK8g9GjBSu5SHIZcE11hS55K9s/OtDWCMxzjgSjAtYmKEXiOjZFMI9B
	 f7WmlM5G7xzabx+eV4GmhQzeXgw3a5xyYMUZCPsuetRoXs5kgStG9fBemoc/1Prfu3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="YP/J3YQq";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y6u9wHFI;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2025A606A322
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 15:48:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2025A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YP/J3YQq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y6u9wHFI
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F7PHB3650129
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 15:48:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0QZ/NhNToneB6ti0ZMHMyp8ux0fRS8yavTbhXaZw+do=; b=YP/J3YQqp/T2FnPz
	rN8OMxGxBnN6HG3LTR3DdnP8Dvbx0SscR1s6Mc9EGbt3w7CeeaG4W8QYSx94MSu1
	zu5ChLaEtcnU29+V4K8QGc+KglgJ8N1rX51uZLO6E3eJIbBf6QAMrFdD26/Le3QE
	KFZbM1ykrF6Ve2SjWRr+eOJWLK1Us5GO93sXEYCxc6GXPnfEvXRNyWUd8CmsKmgE
	Bc+0UbLO377k81OKGX13GEJMwPF6MluVObbQsXDDdD8/JEqv5B5H6GgeOFOByQpV
	fIZSmD/vx3e/cyqL6rbJgzsWu0Ic+MBYz944iHnknEKaJAPQfrVDw+ZsB6Bh5B7J
	j2mRGg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9ta1hw45-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 15:48:06 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94970ad532bso1130203585a.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 07:48:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796140085; x=1796744885; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0QZ/NhNToneB6ti0ZMHMyp8ux0fRS8yavTbhXaZw+do=;
        b=Y6u9wHFIr9k2uU1KF2uHalXzGjLA2iDhtkiL1wNXA9VvxUkOvokAhO35unVzxs3fQG
         Ucj8YB0DI+0QZfvxEd9P8/quhWoXfgBIpe5UMbzZlw0bZ/CVD1Z1boRRyeaVzif9+hKp
         zml5f3lNT0+zKK7lD1OXMCkawVA3v9cx4gHT2faxBBWe1ko+QgnUy6Xw1CBHgDyADinE
         USWgwkWJYYaqczdGicOvj7jF9Q45lD0PdCjzrtXvfkhmoZgpYhmO5djNiB5b0oIKsj0m
         bIO3j6O+CkTROLtvg2iGdNLzMiDXynJ6q6MXZEYrYls33tg1wgz5Sfi+R/qxX7tfLe11
         f0/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796140085; x=1796744885;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0QZ/NhNToneB6ti0ZMHMyp8ux0fRS8yavTbhXaZw+do=;
        b=elMKxNo2UhJkJlNzUxx5VqXTswuPMavODYuinY1pyMOfrs/zYiIMzKx7IyQSes3WDf
         oZlIH/mxjGP2U6yAYRUqL9PP+ZUlE3KozjOt/6Fq5vBu7y/u3DXtNZ+1tnV6auDFGY2I
         uJsOFBqk7kTRo4O9Q1QR3iXwNH6Rydy9rcjQH/Td8pILIsyytkJCwKSWcArtk4j38m2R
         0ETTIAlaKhO+WkrLljAy3cUesrwD2aAAeLJdPnobF6r8YqWodTunYHzjFqzq3yvMGbnt
         QAB6NicyCNUPLVYrhQVxZdGGjt9IyIVRl1XpUJCl0LnRxvyMDBZRi9Dg0V0QWpICYH17
         kSGA==
X-Gm-Message-State: APuU4Z+MWuzQgxCaO0xLqO/LiPzHqdtOzSt4JYCMCCz/So8Lxb78BiJ4
	ig1uBbIE9hFiKYQb8Ny7WJv3rSshk/DdIQnBLgXgZOUijOnH8jG2cIgPVwNr/AUcp4OoT6wzyPz
	NTMw1l8GkfxbIaxxNeT0/BkCZQBiFkxS77XNzNYzWCR5pnqYCzpsqgunb9EeD746puy9k
X-Gm-Gg: AZFdTZd0qbceeEYqjSj1zuhnSr6Fgi7hEbkebTf07TLae46pvhmKmt5717LR7P2EnaQ
	42B8Rr0Pn697OYfgPzfdLgoWpjweEBofAkqceQQfHdGif1TzdGVqZ3spLpa7oIZmAG/5YciHH/z
	v58bFk7KlSn5YsA0KSX3yh1MAl0GXQVNY0oLA1R8Iv5NOA41VhlLVFpmgRMfBThF4FWmN16DpMS
	+uCxZBQzcb+FqoGDabUrC2QYIHiJfzRdIom+G+bSMuewO7B8C6MrTSguz4pjU2tKHiex2gj9QeU
	gsfm6K8D7IpBdWuXO1pygb5lTXefQlvh2kzDwjZZiZZDyQk6Yu1DrnhECrzGGCVxOEQihnlzbrQ
	9ljSrhXQ7QU4R1zfhQnVOHDGiVzrY/c2rSyKRauipicFnv9lp69ait3KUNFedoc55igaSS/3Xi9
	YbJpxwWr/7s2d+jV/5yqWhSb8hzE2Q0pvOgzDJAU4PWJ0aY7sJXl0je0s1VGz2Ync=
X-Received: by 2002:a05:620a:4591:b0:949:6ec7:68e1 with SMTP id af79cd13be357-949ba9b4a81mr6817124485a.18.1796140085334;
        Tue, 01 Dec 2026 07:48:05 -0800 (PST)
X-Received: by 2002:a05:620a:4591:b0:949:6ec7:68e1 with SMTP id af79cd13be357-949ba9b4a81mr6817119785a.18.1796140084832;
        Tue, 01 Dec 2026 07:48:04 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa3882sm70348718f8f.49.2026.12.01.07.48.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:48:04 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 16:47:54 +0100
Subject: [PATCH 4/7] dt-bindings: pinctrl: qcom,mdm9607-tlmm: fix the pins
 pattern range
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
Message-Id: <20261201-pinctrl-qcom-pins-pattern-fixes-v1-4-4cc1a5c7ef72@oss.qualcomm.com>
References: <20261201-pinctrl-qcom-pins-pattern-fixes-v1-0-4cc1a5c7ef72@oss.qualcomm.com>
In-Reply-To: <20261201-pinctrl-qcom-pins-pattern-fixes-v1-0-4cc1a5c7ef72@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Luca Weiss <luca.weiss@fairphone.com>,
        Sivaprakash Murugesan <sivaprak@codeaurora.org>,
        Selvam Sathappan Periakaruppan <speriaka@codeaurora.org>,
        Rajkumar Ayyasamy <arajkuma@codeaurora.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Martin Botka <martin.botka@somainline.org>,
        Srinivas Kandagatla <srini@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>,
        Sricharan Ramabadhran <quic_srichara@quicinc.com>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1251;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=nkH4ijoCh9Uylr+qRnNt/yqRToKAv0pKuMbf/MCIBkw=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrDuwqqNFVtelBoOr7ny0gbI2vzuPVmoflRXXU5
 wYd+QEU+O+JAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaw7sKgAKCRAFnS7L/zaE
 w3ffD/4xjuKq5hmzsP/zqoJRQjQ1gwSVhiDK3vyQMxEteyRZyiIWZYS6eimtkahVfEykFZgPQ6x
 d5titYJ0e0rLcXRupZznexUg6XyLBO0ZElo/bGBX4lK0rKI/oaFBPKx0Cj1soW1Ro1Aym3EVE+f
 /kK/ppGHZpxpZ52i8DKj7EF6afStTSlaqCXtFa8n7PKN2va61FhwJP04CkcLHLQNRRoFNH2yv/4
 IiCS6LuYOpQUDys3qw8CUfiQMwbXCBtTeE/6iu6QNiCicanbjlXQ2XSe8vwF8x98G5kYzJrqABi
 LzojU01XbaHWHjhHJHyMoVNhAgK2h/t6LjUI/25qXMqCkxuKqneZeFQJYgcOMZMtnvv5D4pAY+A
 fUDtj/Xoouptmuu/n7LnbfWu7MHpycpRD7BDaDHZ0SDpojcedNJ/3u6ilyiMEwezeHQTe5Dgo2K
 YXxU9FosQf+Y+Tcz+aQOz/OifN39PN7uQMNNi5Q471jXjpu1CJh3An0RuaznkkwfQNe5GVUeDsj
 sqwr3h9VJigXu40xUI7vl58e+C+iOgPbC29rvUc/tpN/bJkxxpnHfgfcc9dwbTY20Tr5lnRv1QN
 IO7N89vGKsnorAllEl+IMNF0+0MtqdhioGp+QwQ4+Gkm7M4NILn305sSY1+WA+cZgFaxFnqE+/u
 qfq0R4fP1XNXaUQ==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-ORIG-GUID: swokcl4NcYi6D38fXyn5_LrIFL2cFTwo
X-Authority-Analysis: v=2.4 cv=SpkFe/O0 c=1 sm=1 tr=0 ts=6b0eec36 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=o2qMhbdVWYtz9XFdK_EA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MiBTYWx0ZWRfX479epErNXWlU
 2aFBOBVfwArWSfd+IF38KBdARfXOkm9Df4ulHrNJg6GGn/JIel/kPCmltDXyucfUuAhwKg81XQ7
 gx8U90rEg463FKmss+QH4lEqnuGuxCs=
X-Proofpoint-GUID: swokcl4NcYi6D38fXyn5_LrIFL2cFTwo
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MiBTYWx0ZWRfXx+BRgcVEa7Ey
 d2McxGZWb0niU2ZI+LQcHyLZEpx6boTEYzXSxwlmiKFUY1RKxIyD3nVMKZHk9cfMaPBGgt7hFYi
 rouvWIz2cl+dRsDkTQk9sPFuD5ybCx3CBIAVsG1eRr8VAgeXtIo3flPZsYZQ8ABzdJj5jmRxxUs
 jHXHYwAlhQBh3+ADyQay0+8KAbgIyZo2siAeWYiA5rQO3dITcxpu2sjM7M46bRIsVdJWvkohkkC
 JTI94xf/mEZbIBNU143/gsg2QW5UjYziIQsbjmJLaCs51McKQHzowi4EoIvg3kwRatrp/mXE8Vd
 RXJUkJcLeGBIhmX4obWB9Tq+JvwH5obgn2PMJXLpM++p0+kYB+u5Fa/xePRbmnsKgU0yLUo/SKq
 ebe0sVSrWvFo/hURxYYPgvEM/h2h9oKm8ljYlL19M7YGWIcw1VcC3hVkbCFFnYCd4BxEyWFrQD7
 liRvlkeu2LFKmA3mXzQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 impostorscore=0 spamscore=0
 phishscore=0 adultscore=0 clxscore=1015 priorityscore=1501 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010062

The MDM9607 TLMM has 80 GPIOs (0 to 79) but the pins pattern accepts gpio1
to gpio80, rejecting gpio0 and allowing a nonexistent gpio80.

Make the pattern match gpio0 to gpio79.

Fixes: 832e6e3e9d49 ("dt-bindings: pinctrl: qcom: Add bindings for MDM9607")
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/pinctrl/qcom,mdm9607-tlmm.yaml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/pinctrl/qcom,mdm9607-tlmm.yaml b/Documentation/devicetree/bindings/pinctrl/qcom,mdm9607-tlmm.yaml
index e75393b3d196c58f13c7c2f0eb47ac5ab69e250a..1687b4c496a45b9d90a131827d1971324682ea22 100644
--- a/Documentation/devicetree/bindings/pinctrl/qcom,mdm9607-tlmm.yaml
+++ b/Documentation/devicetree/bindings/pinctrl/qcom,mdm9607-tlmm.yaml
@@ -52,7 +52,7 @@ $defs:
           subnode.
         items:
           oneOf:
-            - pattern: "^gpio([1-9]|[1-7][0-9]|80)$"
+            - pattern: "^gpio([0-9]|[1-7][0-9])$"
             - enum: [ sdc1_clk, sdc1_cmd, sdc1_data, sdc2_clk, sdc2_cmd,
                       sdc2_data, qdsd_cmd, qdsd_data0, qdsd_data1, qdsd_data2,
                       qdsd_data3 ]

-- 
2.47.3

