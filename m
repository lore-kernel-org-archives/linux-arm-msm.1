Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796129295;
	b=4q0bC05yT7Slbr2eYnwbLAzEMtc9EzcKnTEv2H73+b0RoEciuVC0fBuLgengFh7qL4vs
	 w9uIrPlxwOo07y2g2HpG6zRHiqc8JplhwZ08L/OXF7B3sLDd6QEAg+YRb2G9dW86Yyoi9
	 apLKKoF3lNv1dNtm5P89StOiLeUg/shm63sJH9j32r4zJ/ci1eWZBFayjhCLQg8baLPIQ
	 Jyc5E32MICM8MoDpH18rb4x+yoRJPVmeKfsHuBHuj7Myc4WLGzrxEUsdfP8Niz2fxS3cd
	 ZEBC6Aw65T7KZ3MVrKNoy+mpk5d0/+Yr3JRJzafCRnMsV/hbhQOiMEv0EDKyxr49JhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129295;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=sdHfAwVsSM3RcFXjJBfo1djxmQ4t9JJY0AduxKTzTBY=;
	b=f5kE27fMQ+hPiIwuyMaDHD5CBmk66wtgkesFT8H6V6L808K8O+IdUFER7M5AiDF1lxjf
	 2mNc55o5ERlw2FjPYZggbG93y3Ow7A7YH2DGf8VElxTstEjy7WxNH5OXqieicvwAiMlU/
	 KP2rKdXcOoEWUWXUwdozuABpKZeRJJMjT378E7oMcqw2dOq7ZPy6iDPRze2b0+aDx1r6m
	 ioNWZI/NCJy9lq1GsoACEuSAQNftiq+M8eyUf7Z9u8dgxqBM5Yq84ArrIbjlhOSnZIS37
	 HAS8QUm0sL6/maPGtr+NuJ01hwsCJhMbP+0LpEy4P6atcKmdsWdxMQ1AbLNHlgw4Rdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="K//I/jmt";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="E/Vno0aB";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51CF460A260A
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 12:48:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51CF460A260A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K//I/jmt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E/Vno0aB
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AQ7TT1722686
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 12:48:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=sdHfAwVsSM3
	RcFXjJBfo1djxmQ4t9JJY0AduxKTzTBY=; b=K//I/jmt3jMYAw18dARgdB/xaXB
	Nxc1Q1Gq9AyM1yFaIQS9lZH4HRKuqTP22iDI/ORiMTxN+forwlubGv3nwQAtsJc/
	DxC/AiGoUyERJJsAVjYrIM46E9CRLrJ19InAzATPWl/1lJlH8UviB1+r+0b+pcKc
	4FQJfkTbuu3m6sqDMSBEd/+OwxAnwfTWZVbH6yJwXMr/plpGA2s52XwqKmSg7FwA
	vBcDa3pf7F8Ju10fBaSvWSgnH+UzLbLIrqrII3kGC5Vt3ag6AhhTzk9e1V/g2MKb
	hEmXMp9LIjKkni7XVmNWgHAuLA5NmvKT8PrXe+9J5PPlDbkQ0IUEiT6zgMg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9sadhfn2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 12:48:14 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f2373e9b4so1364231785a.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 04:48:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796129294; x=1796734094; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sdHfAwVsSM3RcFXjJBfo1djxmQ4t9JJY0AduxKTzTBY=;
        b=E/Vno0aB3UDgQIABpaeMbcFCEJ9wHfbOzPYOgDtfmwSkRFHaobikBZfS7seGun8Ylc
         dU7nKWjp0iqybRISX1SMq8sDtugG1f9qQrkRavKI4/FLz4XyxZWsBHU1ZfWoYMhZ9EPA
         a1n229q0AAxdnKsCg1XDx8K99g9ZR30+NbyezmlYc0DwN0f6Y242Xd+Q/Vvx2Mp0I1Dt
         WC3/uteLM493cv1YGAOE525+WvdN9+vsW1xzNucBy6isiLjHNrgxoueyhj1Qm7JwcaUr
         Ag0UsafaxSSVxAGcWM+QOgMstG7CDz+sf6UgKJb4BGRfPHUqn7odxuPA8YzUFUJKvLTE
         G1lA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129294; x=1796734094;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sdHfAwVsSM3RcFXjJBfo1djxmQ4t9JJY0AduxKTzTBY=;
        b=rvSLTS23wqluFhTnvZv8ViC+Lm5KxHeD5HWGlQvdFvuozTNx0KgOzwEKK1ChZuU9hw
         RfFtSA4K3NbIT9Q95kLmJrTtQgyih6V8hgSMb7IdleGqoEqmoTQj4wwdBihZLKbmIgxV
         1UtiBDFBJ6MCDJlnmW2F8A7f46fCdIVkT6XUJVVWYlS86IAV77uzt6LRGHwaf5Mobi8l
         UsqfzOpA2ZYbbxTvvtYB9fYsC4YBJyPIvfr/fdJHbP6OBcC5lHSZCcy7zwCMdYHB5i24
         N5fx4OHeTPH8CQe8C1tZvgW/6e+c7C44419up7QFW3FcPHPmHiGsVVZxwCAdr5fAuFpM
         VgVQ==
X-Forwarded-Encrypted: i=1; AL+hErG4iUXxlE0qR/MjbrAA54VF6eJ2GL0kiyONrtfAHZdVHG1cRBlEx5N+CZ7MioHepfiYKM5VtBRK/IFP+aRc@vger.kernel.org
X-Gm-Message-State: APuU4Z/wpTLYs7YuBLhKWN0aB2UX4vpJEiG4+N+nOGLMVII9lq42lgEu
	mhbNsgWa28xyrTvDfTx4NHGcZ3ds3OZHp9rQATaPrTnWMhCdXbAVWOzjL1GadRRAQ8YGsdtGdsx
	EULBQyu6EUiJEHMEX+nTyjYB4ceSQVq3ffPFrQwA2UIBWpx42ZxYov2KeBm1KxgwEouOc
X-Gm-Gg: AZFdTZfB7rnwRL9WaJP/yArnApxpZ1YR/7nZnWPWngbJ3AxWTsj/QhJ8nuoV49pLEf4
	PP25Nt0G1rBYvWcfCYhSnQv/Sf88h4makTpSvjZ1ZrbZBSvHBq/unPWDTDQ581TKAt5KhJZXUVc
	wjbMu7ZSpwlu3MXMoVOScdDx4gq5QDZoW7xPLAPN9cEdTUtSh6FgX9fgHv7sH7vmF5j0AniM3FA
	rsRI2dDUuwzeYdCW0SmBH+Eqkgtsn77upFoJEX3R6H/e+1njLyBvmgKpTM8B66y5EW+d/bMlHm6
	hspfZw1OqUPE11KbzM60zYQM84B7YlkQZo5RQAvAUBXiTllbuGu7QLJCGuGAu9uonnxocS2T9YD
	uYGBH1mfKXnRxv8pmDVJ5IpfZvnW5oeHjnQtj9o7wfF1uxlFC58m9oeVWcVNVTkxZ
X-Received: by 2002:a05:620a:40cd:b0:949:5c62:e775 with SMTP id af79cd13be357-949ba9b991fmr7129438285a.15.1796129293592;
        Tue, 01 Dec 2026 04:48:13 -0800 (PST)
X-Received: by 2002:a05:620a:40cd:b0:949:5c62:e775 with SMTP id af79cd13be357-949ba9b991fmr7129432285a.15.1796129293097;
        Tue, 01 Dec 2026 04:48:13 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853a9687sm1131892375e9.10.2026.12.01.04.48.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:48:12 -0800 (PST)
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
To: Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>,
        Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Randy Dunlap <rdunlap@infradead.org>,
        Shuah Khan <skhan@linuxfoundation.org>, linux-sound@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        alsa-devel@alsa-project.org, linux-doc@vger.kernel.org,
        linux-kernel@vger.kernel.org, Ravi Hothi <ravi.hothi@oss.qualcomm.com>,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Subject: [PATCH v4 05/24] ASoC: dt-bindings: qcom,wsa8840: allow one sound DAI cell
Date: Tue,  1 Dec 2026 12:47:34 +0000
Message-ID: <20261201124753.196748-6-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201124753.196748-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261201124753.196748-1-srinivas.kandagatla@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: JlBFWdKpDDrICjgGbeHR2YhVuIbMk0fr
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX1BktOWDCfih2
 +oK8T7ihNo0Gt91kE18iyyLDst9c0JkIRiPF68OGIb6oncsPT7dJpsXCVOeDMVCxBpLryeS7OYU
 Qsbm1HD/wPqUYePvlIZogP3VOmnFEFOGZUNi74MRVA3Dnn2gwrVWurvsRw67q3dklFJraIsRGTv
 6Kr5Nsv10RFJUaoNUpu56nR5vXOJsEx0ksfiU952aJkMgHY4zzz6tBnqTPz5e80JKrE17BeubKa
 qMLZnvuocwXMk+PhBqkJodf9BFRHl3ss/4qnpc6Pb3Iz01QKf31Gc2swdu/Oru8b2czUBJ+VMt2
 Ir+xru1imalbfvRQNjloh5OPQWAEqN/bQN+sQ/9J34yr2Tj4A/ZNFuWzS3sfEi+9u4KIm1S7Fto
 K5Q9uz5gQbLV5pFoYZfDtZ8gMhuoou/goDZU+lL6J/Ku06xqaKLuD3Bvzp2bPxs9PqajdItexiM
 CjqABQE9aWAsug31r7g==
X-Proofpoint-ORIG-GUID: JlBFWdKpDDrICjgGbeHR2YhVuIbMk0fr
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX/WSBXA2wKWmu
 wJMP9Zo/sQc6jCFeg2TwDyFKxX5NS9ddbzmibyKj1/7ghthgkx543OrkR93/T++2WznuXpjrH4F
 EOH0/GOE5G8vhXjbTFBpMG/wpG+Nyz8=
X-Authority-Analysis: v=2.4 cv=SpUFe/O0 c=1 sm=1 tr=0 ts=6b0ec20e cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=kSI3p4Jxhxt2vPjtXf4A:9 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010050

From: Ravi Hothi <ravi.hothi@oss.qualcomm.com>

The codec now has a VI sense capture DAI next to the playback DAI, so
boards which wire up speaker protection need to address them separately.
Allow '#sound-dai-cells' to be 1 for those, keeping 0 valid for the
boards which only use playback.

Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/sound/qcom,wsa8840.yaml | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/sound/qcom,wsa8840.yaml b/Documentation/devicetree/bindings/sound/qcom,wsa8840.yaml
index 866c5e780fb0..42ae6d60a874 100644
--- a/Documentation/devicetree/bindings/sound/qcom,wsa8840.yaml
+++ b/Documentation/devicetree/bindings/sound/qcom,wsa8840.yaml
@@ -41,7 +41,10 @@ properties:
     maxItems: 6
 
   '#sound-dai-cells':
-    const: 0
+    enum: [0, 1]
+    description:
+      Must be 1 on boards which use the VI sense capture DAI, so that the
+      playback and capture DAIs can be addressed separately.
 
   vdd-1p8-supply: true
   vdd-io-supply: true
-- 
2.53.0

