Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798713807;
	b=C3dQNq7nHqULRmz6y1MPUKSE/x4Bi6L3VErubMrPiSiLS9uR1lZZXQroG0r9sp8nUJ65
	 /B/xpLl4byJKfEfSccgWfYIJx7TpRA8naLuGfeYPS7ByR/vQlrmax18mBXKlVP0gGsn2R
	 FABkHERRnT69e7S0qhp9chtpgm6fzZ3rjLvZ/IJVDQdz7pjGGsWcvT+3XjaVaoDcvAnI3
	 zAmvNuXfJ30X44kSrjZgL/uY8/jazIDUZw97SpGvcuXqe754ZWbK68h1HLxeCTxXRg5Ua
	 OAP/KipaVDNhvzefd6zylaqGb+qHp933Z+Q8P9l75+TzPx22uG6ZMcrJWmItrFEcQpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798713807;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Qqb3zZ2Va/kKh7+ZnXidsmRwUK47a+sDD7gKSph+OSE=;
	b=1DPz6+9phO92SoUvtsneOXE219kcHwza2UV+rATu0k4FwMHV5IN7YrYRt/3/GdyhrCDK
	 PgzyeSkIk/AZXEcFS/tpqKJZfE9Q6qrm2ijHpZEMxSgjrLabBwE0Bh+/xvRi1FLHph/RO
	 N2ZcNtIySBSfs7Gs9mP46cN57E+Muz3dxO1NkOxeTQtcjPTICvKrhvDLd5tFFHTov2VHu
	 a/K593gXkxTPKJQ9iDye8+6HhVQJ0+Z/LjoTgDf7WXUrZDGFe4P06Aa8V5wYOVh3xsYYo
	 YZtIss/VmyuhVgLldABVcUnOmKg6E780jH8bSyAIFXTjpaMQT4KnMmFlmm87yOwjvtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mNCfX8Tv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="WA4QN/sZ";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D9DE606A686
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 10:43:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D9DE606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mNCfX8Tv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WA4QN/sZ
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BVAZOFg1903450
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 10:43:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Qqb3zZ2Va/kKh7+ZnXidsmRwUK47a+sDD7gKSph+OSE=; b=mNCfX8TvS0BZ95Qq
	RCZ4YLVObePkB9BF4KsQThtPHqI3q8M9bWUYyCfZT2sJ3ZT74OorSZ4S86IfbZph
	Ni5ZS2HzJp14YQ+kBybmocvW2+/tRJCVZMwKuwSP1x9wb14zNQhpq4GFCAFoGZdK
	yOgsnsKka6DGAVRiJ9fYd1op90wtm+sjIp1UfuPZadLPflw2NCvkjHbFcC5990L9
	Svhbn6p0pbdP5jM4k68L4McMo2nuVV7359/rcXeNLeZw0KjWW2OC57OrPFLMrNid
	XYibudI4xqjrRRHJo5AQfwQy81oW/FtOFWvOoud5rnTH/sx9rlCuKzaPG+SzRYkX
	OjPJGA==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jwcbfh8q6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 10:43:25 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3bce91d3800so1928491a91.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 02:43:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798713805; x=1799318605; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Qqb3zZ2Va/kKh7+ZnXidsmRwUK47a+sDD7gKSph+OSE=;
        b=WA4QN/sZhvPZvvCgjFahxVCL+u6+4QZiswvTYlRLCcqT5xxXOlU5S7qqb6e4sqyfZd
         m78ItXDQ0uYEjWeMVSfd60yjEPLQ12sNuVo5QnFRgkHjyi1rTOevA+sFUmia13XfPeCQ
         d7w1fLEVxe74NypLfcZsxFS2WTK+6AiRPn3QfpEVgGhJ/i7eiHH5MNmC+xDW2UG8Ltwd
         zIlRveGu1qKlB5YK0EIVlYaiGMDi1EG0/4t8k+hIj359g2NV9bySjVb7SrNfxf4lby60
         0eHTRuqqHAfK3ltvSfAPYL8g+L0hi66GO+mNz+faPi9gTzm1N2KnoInrxvBVLCiVJYy6
         lR/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798713805; x=1799318605;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qqb3zZ2Va/kKh7+ZnXidsmRwUK47a+sDD7gKSph+OSE=;
        b=mpzY+rbco0+j84k1VFNWlcortfiCkTLMvE9UKC2yLFboi6YGcK9Ia1IbZDrWrJ/1Kl
         KUt6rzs1a9wuyIhHXflPVtYhnEqEGRjH7O+O6ZNrNTCbGn2oLPkRlhhPXGHh3ntwz0bC
         l3Rt1ua5tZNoGYhW0VEWXmDgXIz4nmw6Yd8U+cdbkO7UFaL5CURku8XWf9W7A0sGpI3w
         heuQRhwPjolJH1t5M29qPNT/nqg81Uc9skqMI4pEvwz/ado2KPEH9lA0vWH4nk07ZGRB
         skwb9hxg2ffbJrQaHVFDI6Q/uFqLIjSsfy6h9nnH+v0Z9kc62num5iaVz+zWnBjDMx4+
         I2Ew==
X-Forwarded-Encrypted: i=1; AL+hErHYWHKB3ALe6wLr5sWBpoeywC2KkWPxeYk+V0N9qauoz5Kj+gVmBnXBcg2gdJsPY0pA9cRbAkSK5vZSaEJn@vger.kernel.org
X-Gm-Message-State: AB4q+uFxwthyBOYOCFmWFAzW2szyQ5LNzN/eh4sa+Ezdw7GObrRGp57B
	YJsI3rMtNnDBGEHyXv3BjpXK/5Lt5h+ws5+a/OQq8suqBQJ4Q/iH+ZwZVxNAmREdus9h0+G2i33
	ncXoB1mTT2I4FSd3HCvcBCwW0Er6UZxKLZzEwmWpOhpM3YhhvQAqdaV6O/O2J8+zw1Gsv
X-Gm-Gg: AZFdTZfztp8VCcS4bJr5O9m7BtQhBTect6Xzo0+IBi6nR5PN+QteLaNWbPseF+SRmYY
	jPs2iFeJ7YpCNCBzHw+am+69MQCFYAdq7dvvijtmgkEye9uNJMIA+1wTT6KCJbQOHGhRqVp+BVW
	NFRCHE/xlwwc2xChNb5u/KwoN76Vfkfyt4ommfw8KBWkJh/fA9s/5ZDsqB7v/sZ7l5wzLjNb1++
	imVORHCbkpSsaKc/rXoaCl3S8VV7XY0ucajM774xOgkSESm8G0EtZJsJKLIHtxsZp3dfyX/bm3I
	zbMox7IhoVshigPtkQE1ZXcZqgmZ3WonlOf8zUJoxLqS1Xg/QnQmQ5gLlfRWFiLiOQtk2PTH47O
	YkbEIw7Ms3gMlf/ABPLpEJH23BwqbTEB9zq0mYKYP2oPU3zDI32SEAvznh13fLisTP/8UQlcN8G
	0WjWpCxmyVDillcw==
X-Received: by 2002:a17:90b:4d0b:b0:3b8:adaf:db13 with SMTP id 98e67ed59e1d1-3bbbb6b5841mr22440642a91.30.1798713804783;
        Thu, 31 Dec 2026 02:43:24 -0800 (PST)
X-Received: by 2002:a17:90b:4d0b:b0:3b8:adaf:db13 with SMTP id 98e67ed59e1d1-3bbbb6b5841mr22440609a91.30.1798713804217;
        Thu, 31 Dec 2026 02:43:24 -0800 (PST)
Received: from hu-gkohli-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7415ffd7sm59935444a91.8.2026.12.31.02.43.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 02:43:23 -0800 (PST)
From: Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 16:12:53 +0530
Subject: [PATCH v5 1/6] dt-bindings: thermal: thermal-zones: add
 hardware-binning trip properties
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
Message-Id: <20261231-thermal_bin-v5-1-215c58f5d3ec@oss.qualcomm.com>
References: <20261231-thermal_bin-v5-0-215c58f5d3ec@oss.qualcomm.com>
In-Reply-To: <20261231-thermal_bin-v5-0-215c58f5d3ec@oss.qualcomm.com>
To: "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Shuah Khan <skhan@linuxfoundation.org>,
        Randy Dunlap <rdunlap@infradead.org>, Amit Kucheria <amitk@kernel.org>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>,
        Amit Kucheria <amit.kucheria@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798713789; l=5962;
 i=gaurav.kohli@oss.qualcomm.com; s=20260302; h=from:subject:message-id;
 bh=qJVvnXOl69ZFcGw2Fyo+WP8tS6yxl8hSPWWJHYPGu4c=;
 b=QVQVVFJFQ3RSmoTaVTonGSSJnLCSFW0bKNXhkLyXb1mkkOgsq12S0bbpyPjP4dLjdXg6FtJit
 HwlCNcEQoAhCC20ayozAo7t70ssXQpLEHYo7q1Zz+kesNg1mKyAzTgV
X-Developer-Key: i=gaurav.kohli@oss.qualcomm.com; a=ed25519;
 pk=IdNsqe8rWsF6dbpGHfwPEH9zM0nbOdRH72HxUT9qPak=
X-Proofpoint-GUID: WX8oYTkg9EEvmrWPg7dqkxTXNJaBygWw
X-Authority-Analysis: v=2.4 cv=RrRQvymK c=1 sm=1 tr=0 ts=6b3631cd cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=qYyYM4WGWDreDM9zcTMA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDA0MSBTYWx0ZWRfX5aJ9XmtyvJ9n
 f+akBwxX6ijrKoNXh/uiFehq8d1MgBQZUXnAFwyHN50bm5nRqLAa9ridgwIIsse+Ux+wqITOWrT
 b+2SVcUayMxX3LmeJV9g6CroBrCkZxg=
X-Proofpoint-ORIG-GUID: WX8oYTkg9EEvmrWPg7dqkxTXNJaBygWw
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDA0MSBTYWx0ZWRfX2lCSbbsgGdPG
 Mow4q7sRjakuRIHoQ8aa8F5xfXOMa/JfnFdROOGgaiBsfJrSfrK1Ndjn2/6hyePR5QjUAq4DQGM
 U92ADxn6QnJx+jlE3PHcx3ceUi0cBDE+ni4mDk2re07hS9iKADPvChYF3iGwYQ5ndTLJCB6mtoG
 fomLNJmOPN72tKYhp4FI4hRAOC0bJpsyR4SdbWZjLCfzf/Gre/34akVwQc8Dxd9k6GRlvuRKcmM
 m0ADYL0mdmQVutDoB4oG7VZdKvEMntV/mFd/95FMH9eUGFHOesP3vpUuz0bIzVntK40wGpNcA13
 Esgycz3HxYbUF4z2OvDNOiI4rtuV9PNxviJF3jqQ7S3t9Cjk0mTJQ+qOZJMrIebcHFKr1neR8Hs
 W/01o34gJkV6UCjvhj1gMhnV05VywCbzMzqYTqW3947hoosU29G8DQjE63VyAR/CbL9IWRXOsKC
 A5lU3B0r/DqpXKlw4/Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_03,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 bulkscore=0 impostorscore=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 phishscore=0 malwarescore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612310041

From: Amit Kucheria <amit.kucheria@oss.qualcomm.com>

Differences in SoC packaging can be used to provide multiple SoC SKUs at
different thermal and performance characteristics. The underlying SoC
remains the same except for how much heat the packaging can dissipate,
thereby influencing the critical trip point at which an SoC SKU needs to
be throttled. This SKU-specific data is typically burned into fuses
during manufacturing and can be read back at runtime.

Add two optional trip-point properties to describe this:

  - 'temperature-bin-millicelsius': per-bin trip temperatures, preferred
    over 'temperature' when the trip depends on the hardware revision
    encoded in fuses.

  - 'thermal-hw-bin': one or more bitmask groups describing the hardware
    revisions for which a trip point is valid, modeled on the
    'opp-supported-hw' property of the OPP framework.

A trip node may carry both 'temperature' and
'temperature-bin-millicelsius'. 'temperature' then acts as the fallback
for consumers that do not know the bin properties, so existing kernels
keep registering the thermal zone, and for hardware that matches no bin.

Signed-off-by: Amit Kucheria <amit.kucheria@oss.qualcomm.com>
Signed-off-by: Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>
---
 .../devicetree/bindings/thermal/thermal-zones.yaml | 73 +++++++++++++++++++++-
 1 file changed, 72 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/thermal/thermal-zones.yaml b/Documentation/devicetree/bindings/thermal/thermal-zones.yaml
index 72e419124f98..4b8737cd6e87 100644
--- a/Documentation/devicetree/bindings/thermal/thermal-zones.yaml
+++ b/Documentation/devicetree/bindings/thermal/thermal-zones.yaml
@@ -152,6 +152,70 @@ patternProperties:
                 situation where the trip gets constantly triggered soon after
                 cooling action is removed.
 
+            temperature-bin-millicelsius:
+              minItems: 2
+              maxItems: 32
+              items:
+                minimum: -273000
+                maximum: 200000
+              description: |
+                An array of integers expressing trip temperatures in
+                millicelsius, one entry per hardware bin sub-group defined
+                in the thermal-hw-bin property.  Each value is the trip
+                temperature for the corresponding hardware bin.
+
+                Use this property when the trip temperature depends on the
+                SoC hardware revision as encoded in fuse values.  The
+                platform driver reads the fuse and registers the
+                hardware-version bitfields with the thermal zone; the
+                framework then selects the matching entry.
+
+                At least one of 'temperature' or
+                'temperature-bin-millicelsius' must be present in each trip
+                node.  When both are present, 'temperature' is the fallback
+                for kernels that do not support hardware binning, for
+                hardware that matches no 'thermal-hw-bin' group and when no
+                hardware-version information is available; kernels that
+                support hardware binning prefer
+                'temperature-bin-millicelsius'.
+
+            thermal-hw-bin:
+              $ref: /schemas/types.yaml#/definitions/uint32-matrix
+              minItems: 2
+              maxItems: 32
+              description: |
+                Bitmask(s) selecting which entry of
+                'temperature-bin-millicelsius' applies to the hardware.  It
+                must be used together with 'temperature-bin-millicelsius'.
+
+                Only the mask format and the matching rule are shared with
+                the opp-supported-hw property in the OPP framework; this
+                property selects a temperature entry and does not make the
+                trip valid or invalid.  The platform thermal driver
+                provides N 32-bit values describing the hardware it is
+                running on, in a platform-specific format.
+                Each trip node may provide one or more groups of N 32-bit
+                mask values.
+
+                The total number of 32-bit cells must be a multiple of N.
+                Each contiguous group of N cells forms a sub-group.  A
+                sub-group matches if, for all i in [0 .. N-1], the bitwise
+                AND of the i-th mask and the i-th platform hardware value
+                is non-zero.  If multiple sub-groups match, the first
+                matching sub-group selects the corresponding
+                'temperature-bin-millicelsius' entry.  The number of
+                sub-groups must equal the number of entries in
+                'temperature-bin-millicelsius'.
+
+                If no sub-group matches, the trip uses 'temperature' when
+                present, otherwise it is not used.  If no hardware-version
+                information is available, the trip uses 'temperature' when
+                present, otherwise the first entry of
+                'temperature-bin-millicelsius'.
+              items:
+                minItems: 1
+                maxItems: 4
+
             type:
               $ref: /schemas/types.yaml#/definitions/string
               enum:
@@ -179,8 +243,15 @@ patternProperties:
                 The active trip type can be used to control other HW to
                 help in cooling e.g. fans can be sped up or slowed down
 
+          anyOf:
+            - required:
+                - temperature
+            - required:
+                - temperature-bin-millicelsius
+          dependentRequired:
+            temperature-bin-millicelsius: [thermal-hw-bin]
+            thermal-hw-bin: [temperature-bin-millicelsius]
           required:
-            - temperature
             - hysteresis
             - type
 

-- 
2.34.1

