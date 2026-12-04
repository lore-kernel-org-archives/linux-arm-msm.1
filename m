Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383892;
	b=y0MUXycgVShjpuXcGhmHTOtsayImTmF0YG79lwUwkruinCW+6wb+fjHkKqlVJaeEm1RO
	 Lq0A9H3YIWg8mARyRzDjQo6Z7Hg2WGXiCHiM0hJjaR3KHn9FRdx1NZlw9iNbFBX/SLORg
	 b+ZS8PwtIIejk60WrNqXZ+OxqiTakNzgJDk3VF0uXKilGYkWNLzr7ocYXdK1qGO8F9yQm
	 lii3FvlKxEdyKcrzLLN6MFSZ7lSuSh8k9zJUJnaSx/jKhhSV5ytIJXcdinPu5M0b2/eHq
	 U/SWIUx3429flikU5eWMsXqxJws7MsZe1fstYolM3FuuAHV2oORz1/4bkWJ+Fv4Rgbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383892;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=sdHfAwVsSM3RcFXjJBfo1djxmQ4t9JJY0AduxKTzTBY=;
	b=N3+LP//s0iD2bje4bv0h6Y5lG6kmMFPt90rqk6kMGv9+pVov+c+qN8NgXS7E4hvkPptI
	 UCr2I8uPxdn1onwi+sxxSoOTtKvNuBGXLfXKxeL6D0PhwLnGSchhmYFb1npC2pkSm0n9b
	 Tg1fh6VkNo3yrr+aFaPzefVrnLOEXAXnTJ4pJItWL4L1HQgaJavbeRasbf+H24Fm0ctLe
	 o+yqihbdigrskWpb8v6dbVWWbJPCVmmUdWaRfhBwP6ouCioMXcemEFHSdWJhsogFRoMt3
	 qJhGiaHN83si4loaQ2Dp21nbbrCV3L0mqkPo0+ujuFuFpCjOF6QkARcLuxIxX7la9Bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B7keVwQe;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="OJXD/nsR";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C35ED606A6A1
	for <linux-arm-msm@vger.kernel.org>; Fri,  4 Dec 2026 11:31:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C35ED606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B7keVwQe;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OJXD/nsR
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BIdpq2471565
	for <linux-arm-msm@vger.kernel.org>; Fri, 4 Dec 2026 11:31:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=sdHfAwVsSM3
	RcFXjJBfo1djxmQ4t9JJY0AduxKTzTBY=; b=B7keVwQeBQ6DmPKpDIOc2r8HzMN
	qrjdwK0y0F5zBUHnH4qrHg6gA0yID1PXIxu8ne3GG1p5mS2OWra2dlkciX+kq51Q
	MPInGCU4/Q3n77E0fOlUdQVs1q4eAH0Z25LIGJkoUQ0e+LAunxi9WhFxSPwYK+O0
	B+xgXczE4Vm14fRsz4QaAL/+4JHqkLX7nXBJ0gPTR59K39W2KSlMWUhapak5Sd/X
	O47fQ/A0XSYVZvNjq5PlsjFq04gCrTySB56lyquAztjt621WaqMrbffLKLADCl6X
	dzBbTpWiMfdta95IzzQ01Z8ePy02toE0dYlIEgQml2jUmP9AnULkx5q2jBw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7xs46c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 04 Dec 2026 11:31:30 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-947a607ec40so82097485a.3
        for <linux-arm-msm@vger.kernel.org>; Fri, 04 Dec 2026 03:31:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796383890; x=1796988690; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sdHfAwVsSM3RcFXjJBfo1djxmQ4t9JJY0AduxKTzTBY=;
        b=OJXD/nsRcGdb/vmCprThfey6zzlZ3KXaeX1FAFYDjOWtph3jG1t7tyl5qV9tJFFrq4
         H1SlkYlhSoZEAv+uHI5HV4+nuoilteYDpNr5pUOYzwU95BCTT0iHvsaYG0g8tEKu2o+h
         VdqZTZFgU5IZEgYgS4wnDkxY0KT0/bCbmZXnWPpWNXTf/UcnCB+wkQ7yuoYBmwshIfvM
         w36UhdH/Dgi/DZt+Ba1M2iMc3qdVpWAHzCkHWLXsJctuxI5cdX2igJsW1aatiAf2pQXh
         PqhImfJvPYUxF7FNcVrgmKTwI8tBQLEDQtlGNEoGznvqSKE+8p4pR8VgLtXqzu7Ed0XY
         OopA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383890; x=1796988690;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sdHfAwVsSM3RcFXjJBfo1djxmQ4t9JJY0AduxKTzTBY=;
        b=rcRtSVBnsNXZ6mBzi68amOv7xesBOGXLMWogZiQ/UQJBfbhwRXyDsgefugtw5mNYIR
         mm8ugjcP/J9FClCZTU7KxAmEia89Bou5CLSmKLk9pngwWr3/cCXxKFHWEXG0kAprfCgH
         SjcbeILUoJ+0VMYB8tiLFfKrZ1mSPLeZRqedm2uvPyVD59XGJpDv6rHSuFUTWBFtNkfu
         nUKd2r4P6hEcW3IFXXLDIDwjcrWi3m/JlHU2NeJFRc5m/zSY+RK16hwbH6mCaMFDzTRU
         fWmN9/f/zLZG5fo66PXw3wg30C+LZocgemVdj5rARDfSjcVfqyo8SE2zwT0CE9A1EXWf
         tAfA==
X-Forwarded-Encrypted: i=1; AL+hErGx0zJ0nXHoYr8KudHRF0do7TGKgHzenP1b22yeTjEyCJVkRj71mCrGx6gbIqahrNHmyfoSvZZNC0GjayG2@vger.kernel.org
X-Gm-Message-State: APuU4Z8da1v8t5gijD2Fn7PkcIQbriKi3o5IimYEKHawx8oJcJKQiK90
	RUuLpu1Vx7xCQ6hE7n2b/J5ouAFxl2Yh3N4l+KadAHZSc40yBzRVTnjr8pQIAKNFon+xNJamozf
	yrYgJ1aGrdSOHqVsizMhTP9WyJPmjB2nJYU34UC5seRtQRLLTCqCXDm4EMY4DAFiR/LT9
X-Gm-Gg: AZFdTZdm3nWCE2PcyZ5PYyHDlpZNjf5EUgoJlpY//6D+Nn6H/djPGa+M7scR4xxe/or
	Cns30Ip0n/9h5BkntHgakd0M5930Yv21P3XraFJRo2owY8z9niaehp1VGWfY65zYN7HHVpdMSq8
	iD6GmZeVtmjN7EuBjJgInd5+jd0vt0N84iUbf9NLpjVXtBd0JqBY54pdyXg3qo5VWEgqC2LSdQb
	j1WXyCgknBEkqHej4xMTm52zOgMHE+l5FiQXN++FlbZ2DE/by7AFU1ZQKk8K29jHfeu0yBZW/T7
	2+9i/S8Dt19wr/exF1vw6d+im6vCnBM3SESBX1RYOmUtw0HsjaSW0eMFGf3H9UPeIRDpjFP+aYn
	DDDWiy2mt6Fn4QLdNZ6cs4ayNGmAoFQdaeQSkgEFBmP7vxE4XASWC4JSgt3OSHHBQ
X-Received: by 2002:a05:620a:488f:b0:949:70f1:de35 with SMTP id af79cd13be357-94a82688638mr236281485a.7.1796383890120;
        Fri, 04 Dec 2026 03:31:30 -0800 (PST)
X-Received: by 2002:a05:620a:488f:b0:949:70f1:de35 with SMTP id af79cd13be357-94a82688638mr236275885a.7.1796383889588;
        Fri, 04 Dec 2026 03:31:29 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1737db151sm4562774f8f.34.2026.12.04.03.31.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:31:28 -0800 (PST)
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
Subject: [PATCH v5 05/24] ASoC: dt-bindings: qcom,wsa8840: allow one sound DAI cell
Date: Fri,  4 Dec 2026 11:30:41 +0000
Message-ID: <20261204113101.1141644-6-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204113101.1141644-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261204113101.1141644-1-srinivas.kandagatla@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=Jv1kP84C c=1 sm=1 tr=0 ts=6b12a492 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=kSI3p4Jxhxt2vPjtXf4A:9 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: 43MPUq-38esoIbUhrPbM0Siv8056ZOPo
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX40UKfC6U2Py4
 flQXFPOC5UAB2HAGsUaZBQ1E/PgEkwGT3ribCZ+SltmP+qTtywiQOpOB0pcov33u8XbsfebW0pk
 D7PTt5nSDdtFqAs+wWWO8rgw9VJM4apmrgTCaGH2e6cKkr2CQQ+YIkiENu2SqW+hzUDiGBmvjc/
 E3qC+9dmUNIAuxxCV/ot2cHRL9sbDCVEEUwhkElurAdoJt/BpKdEycxUnmu/4EJsRn5PnxipKSO
 BzA4vfvPUiVRBoKD5Ek+Chc8b0O+lD7Ek9Fk/cEbic2bbUGybuPDkM4bZkKREqW93ZHVTMAagRC
 8F9XmLpaTj7HYqkKAWeKU7QzehxhnCSH0VGHq/+vDi9tqeJufC6Csexcsl7UWJxg7fmtyuZ/XMw
 buZN/0x/Dk2RulJIjz9SEBwh4+89mAdFU4GiDV1Ui+6oY2oefhSJrl8QkEczJgqaBCB1TdRL0ch
 jeqA263QWudIOdtt4Wg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX9RetbduGlaCQ
 c0ff9wKoHrVCaDl56+WQTPQjWYykrgZ+I0MxguYctUDgGTU9P4xXvvn4oEnAQPKislCn6tniqzp
 lUOJDkVezR4UJ78KHgl8jmEH7+okMY0=
X-Proofpoint-GUID: 43MPUq-38esoIbUhrPbM0Siv8056ZOPo
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 spamscore=0 impostorscore=0 adultscore=0
 malwarescore=0 clxscore=1015 priorityscore=1501 bulkscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040044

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

