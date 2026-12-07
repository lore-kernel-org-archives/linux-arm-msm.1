Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796618510;
	b=uL8Oq55rQGUrldy/rSFruij0itgpaWCndqgUh/A6TFtviufkZFpZCE9goF+HH1oLFHW1
	 +QLOR1nu20jTM8oB7OBWrEUoQdRhiHayO6sp/JbZtDnEiPaC4kXh+Swn4UcOUXpZiJ4Yn
	 ZHfhsvafts1IubN6dPeCSQCSunwTMtn3d83rAxol3Suhslfjn7Qx+dD9hxuI/mXfcNFYW
	 Pzaa6Y/sQf+wWfQ1nDvjdvSIdztdY1Z90D+vxPsabXZMyAXlQrMBVbEYUmipt+vZ3O1Nj
	 GtHLhvV5OPYuJWiYq7UGrqiZxqb8YFm7UXPCmS0LyTmnF4umi/ZagZfQXo+qW6ztfwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796618510;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=E+PT0ra8WyFaLm43zuNrvfW5D9vWXQAerIQ10lO9oHQ=;
	b=Sj+huMo9KFKXLQJFOchuqP7+4vqeKLOvEXSa3Fxdf6pn+MlgC5BPEfLa/tVa8Ot/GVXC
	 jVF70FYEFv8fYmRso3Ec+JKJeS6URQokoUPdFzJa53y7XHlycuXnF8+3nzTfD4YfUb5je
	 HlLHw3Mxu0Tmda9eYNVuvx8IDN0lMoECqpivRCiFHuUvfGMsee3HbRXQIO+4yg5HUOLKf
	 7p24L7G/9lno4EP6l+IqtSdcro3fm9UvibRWFYbU8yJ2ejifOHTk6188ojFTiT9e7ScOO
	 bTIcuI0NsjB9BK4/RBtZh8JFh+8oUEf9p9W7/4AboHEp2Cs2qG/zjW1lfvUIyDj6fPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nYEiDdS5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JN8sR7xU;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80F7E60A2619
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 04:41:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80F7E60A2619
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nYEiDdS5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JN8sR7xU
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B746dxi4167455
	for <linux-arm-msm@vger.kernel.org>; Mon, 7 Dec 2026 04:41:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=E+PT0ra8WyF
	aLm43zuNrvfW5D9vWXQAerIQ10lO9oHQ=; b=nYEiDdS5jgDQz2gmkVa94TUW1qY
	u5l4lyYLbRCyORk8V+WcGeew78YwwfgkypQNMEG56OsFgIofUsky7wksH1LGJSLQ
	8uI0B4axrJvFLXcgi7GmT51r5TSNZjLv7CTETyjv9b5bekn5gf4KP1c9+GXDZzff
	MyIzaA1s7s/FSLx4rAnYXUUXtPRtMyvAPSJYyNZhiNFxAbzkUVhKVOYjIJFRovCB
	y61xKzGC+lGMo26dWJBZSSXynse4ReHgvOGzjN2eufvVeWa1jlSPEVWyg1j6Gs5C
	VpHwSwtufN+CrPuotFxBaoT379YOqIa3gNziApWv50DKWSXud69LrqUj0ag==
Received: from mail-ot1-f71.google.com (mail-ot1-f71.google.com [209.85.210.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbpr5ekw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 04:41:48 +0000 (GMT)
Received: by mail-ot1-f71.google.com with SMTP id 46e09a7af769-862a2ece202so3388731a34.2
        for <linux-arm-msm@vger.kernel.org>; Sun, 06 Dec 2026 20:41:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796618508; x=1797223308; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E+PT0ra8WyFaLm43zuNrvfW5D9vWXQAerIQ10lO9oHQ=;
        b=JN8sR7xU5YJUbGiBTe+In/cqCu+Rx/oNoxowmCgj/+SWHwPnvT8TIrBr5erlUcTdl/
         kOvi3EMAggkpHuWx0qR+s3IWptU0SXh3tJy1kmaIjlG7hctMiTwz3LI928snvZu4pl1p
         xPf+TX72ACEemJCEo51X5tRokFOzFjBFhjTExVuFZkrhRbDZhAQY4Uefu6ymN9Daafq4
         g4yv2P7RTkehsQkVSbx/ciik3eYKzS+WrUssNDRcUPKG88HjxwKZo7B+52cMq05TMIh9
         iLyZazB/uhsPJZsAiPEUqYlBbOyDLlif4yQVwFxIsJx9toQ4b2acjQGC6UP9TVIYjil3
         NPIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796618508; x=1797223308;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=E+PT0ra8WyFaLm43zuNrvfW5D9vWXQAerIQ10lO9oHQ=;
        b=jdD1Xbt/6ijdXoK2h3rqD4VPQTjQOWH83KAthlOlwovAEdEbVJGfJJg0+7BqjMRHUb
         eA3GTWmj1u/fMZi6b9yGyAVg2hUvq2WZJvcgHerqfe+888/bWkvNvCmtpijE8oxOuH0j
         efjEDElgnnbfIVzC+wqIp+TSBGaJJSgn+PUFrDz+U7y5ZZ0PWvy6X+MzvF0yXm+OaS9Q
         l+hvifaSeRSakExd2fbboMEE12rOG+6W3RW53+xYeU7b8CiW8+Ew5FSKtgN5SvCIU6F7
         8VNYCEc9IKoE779S1wz9LEyCwNH0Bess6V/wtEEu/YCHhkumlMGjBBXt/HCyv0ePRyR7
         Poiw==
X-Gm-Message-State: APuU4Z81JKnpkU34/BlzzKfJ0HVQ7iaD7+aCri3KcUOsET1ijstahPg0
	tDKnnFlT3KiZLdFkMHk1LWhCVnyw4yb2HFm21S3WHLZmAaXip5KrDuVwiXEb6WrTz1v4LS9CdMO
	tXsgVOELQF5DG7IndYF2MTmarNscccGaqN0tUY24h7xcgSNT/NBxb2fwk2uTub3HBa7y+
X-Gm-Gg: AZFdTZfVlKZX0ipSrpRZiPFc/BWuldKj7DwviaV8rntkdDHM7KP2IqvsZJ9wPtOEqD2
	FqNuU67IEcLy4pi0tmgRKyIeE9zBbxXaDlRH20KwLKroDD+iZ5ctbl+z6DdwAKdRudk7dZh9VYx
	5bSNZwwfHZZoN7vd53fYS2kIxu0Emdwkv0HVveuzLG7wPdjuaPLlpLU1U5hfSr8AAFMAky1fxGb
	QLOfOHCc9Y1J7kmXWhmyvudJCOlk6PbgL94gFzZrCYiZ2i/oT/yeAEoZyFfSNYJjZU3V9UqjaM8
	ibPSMfI/aDSqEAkhg8Y0/wntZJRWq5iGiLaESPt10dXLY9/pPmeDxCjv1Dm7V7HUvAfw9FYLt8x
	MTJnbvsMwuYgPjDOsnhI1e6JqlF07v3MzgReAV5Yi7PYn/zOaTE6CyucLAbaG9uZXgpMXFQq30T
	NeYqzpzG0QC+tPso7i0C6ltfiSa+8=
X-Received: by 2002:a05:6830:2541:b0:862:a48e:24df with SMTP id 46e09a7af769-863f89c9835mr12255720a34.15.1796618507752;
        Sun, 06 Dec 2026 20:41:47 -0800 (PST)
X-Received: by 2002:a05:6830:2541:b0:862:a48e:24df with SMTP id 46e09a7af769-863f89c9835mr12255712a34.15.1796618507374;
        Sun, 06 Dec 2026 20:41:47 -0800 (PST)
Received: from hu-eserrao-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8313082sm9673591a34.16.2026.12.06.20.41.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 20:41:46 -0800 (PST)
From: Elson Serrao <elson.serrao@oss.qualcomm.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Rob Herring <robh@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
        Elson Serrao <elson.serrao@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Peter Chen <peter.chen@kernel.org>,
        Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
Subject: [PATCH v11 3/5] usb: misc: qcom_eud: improve enable_store API
Date: Sun,  6 Dec 2026 20:41:27 -0800
Message-Id: <20261207044129.1730979-4-elson.serrao@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261207044129.1730979-1-elson.serrao@oss.qualcomm.com>
References: <20261207044129.1730979-1-elson.serrao@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: AZ_f0t8uqzLNB0Hktc7NhwSXygxPBBlf
X-Authority-Analysis: v=2.4 cv=Aup7T+9P c=1 sm=1 tr=0 ts=6b16390c cx=c_pps
 a=OI0sxtj7PyCX9F1bxD/puw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=VwQbUJbxAAAA:8 a=iEam2xx7WbKG8qDqzoQA:9 a=Z1Yy7GAxqfX1iEi80vsk:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAxMCBTYWx0ZWRfX1mPJlL5nRQI9
 364CodfNU2I6bXIFmj5LHxAh4gYKDpUdNxPcPNa9UKQViuj5IBi6Ph0zQfNZ5gAuXRlPj/YsWcx
 M9nvSU6xOa4zI220Nx2tTPCR5TA0whE2DTBUZrYCaKZvemYgA7T/Dtc6/TD2Qgl7eIuPlMlDkAL
 IZs1d5fB3Hf9LOeSH2EldoR+1HKZ9U6X5jDuq5fE/mfhYehxcRT9M2zEuH1VqO4Q8NkftoVN2LM
 74MDEBEAenah5bAKDf/pGcAFpeshG+wMSG+KnMvzLVP2uHxg4Kp5BFai6UCygl5FWmBf+EzNz0G
 HI2SqpJzBSGgth2Z9RJDKtIqHvq2vkaHg5eMEdi9jGxKwyr4jNGrZrA/xYRkW+8hgS1/mWu/PSL
 gWCoEL2Ud/tRsgkf5NGbdE57r8KShXfO+Qfc7VFLW0R1yGu/j1QAzOrJPwu8EiVwckqT0sQj3qm
 6Sky/DX/spno38oZ5cQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAxMCBTYWx0ZWRfX/UJ2sMPO2x1k
 P9SpQbGkQlVAao0GenTeRmCTgW3ZqbHP086mfMEr7FdiDUPK9RtPrvTEQnbYoEiO5oxT0UCRcj6
 Ux968SFpHoi7FG+GMiYTr4+y2EFBzHE=
X-Proofpoint-GUID: AZ_f0t8uqzLNB0Hktc7NhwSXygxPBBlf
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 adultscore=0 lowpriorityscore=0 priorityscore=1501
 spamscore=0 bulkscore=0 malwarescore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070010

Currently enable_store() allows operations irrespective of the EUD state,
which can result in redundant operations. Avoid this by adding duplicate
state checks to skip requests when EUD is already in the desired state.
Additionally, improve error handling with explicit logging to provide
better feedback.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Peter Chen <peter.chen@kernel.org>
Tested-by: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
Signed-off-by: Elson Serrao <elson.serrao@oss.qualcomm.com>
---
 drivers/usb/misc/qcom_eud.c | 23 +++++++++++++++--------
 1 file changed, 15 insertions(+), 8 deletions(-)

diff --git a/drivers/usb/misc/qcom_eud.c b/drivers/usb/misc/qcom_eud.c
index b5334665ba33..9566e5373b9b 100644
--- a/drivers/usb/misc/qcom_eud.c
+++ b/drivers/usb/misc/qcom_eud.c
@@ -184,20 +184,27 @@ static ssize_t enable_store(struct device *dev,
 	if (kstrtobool(buf, &enable))
 		return -EINVAL;
 
+	/* Skip operation if already in desired state */
+	if (chip->enabled == enable)
+		return count;
+
 	if (enable) {
 		ret = enable_eud(chip);
-		if (!ret)
-			chip->enabled = enable;
-		else
-			disable_eud(chip);
-
+		if (ret) {
+			dev_err(chip->dev, "failed to enable eud\n");
+			return ret;
+		}
 	} else {
 		ret = disable_eud(chip);
-		if (!ret)
-			chip->enabled = false;
+		if (ret) {
+			dev_err(chip->dev, "failed to disable eud\n");
+			return ret;
+		}
 	}
 
-	return ret < 0 ? ret : count;
+	chip->enabled = enable;
+
+	return count;
 }
 
 static DEVICE_ATTR_RW(enable);
-- 
2.34.1

