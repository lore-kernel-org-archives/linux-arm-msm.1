Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798649606;
	b=L88rlD4OLwpcfPTnmOZmZ5ZMSfmoSIpkGWpjmc59Ld5kbRXie6kjFYh5gwUbHnvXXRfs
	 p/w3AAldCJICPBWzKV/CiimVZrdZ6XXPpB2oA3421gj2zo74BLrxF8eK2sF5+/66Iv2M9
	 iR7mUfjuGj8eAA0Q2xBc5/w5lbhRFrkFJ++2ZDakoAhE8ABf54jRHnqefCDKA8CHzIGyI
	 CSkrO54EQu/HvpRtVHUzvRzjm7It2ze+R0mFTaMYasxFgKdnboJMHseApvTsplanUMtcq
	 14/+DLj8XhpV+xKbwDtsUKdyRfhFcv1cNswDDvt8Kk7SuIfs70V4kFjzyawLGj3tUMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798649606;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=CGW19kiMxZQiqBzNOM8ZLxf+nV6ZwlX3ar1KYXV/Qas=;
	b=3ddvgvYlcuWjisF3xmQvuQ6LgWZS2unThNYk9qwGIC1S5eE7LUQ8aaBtm5CSHBKWSHT1
	 XprVtF3naAGcJzSHjjVWNNs550WpRbnCzlK8MSpQ52fzEba3jdAAS9yC+RHQNXBC+t9ur
	 a1za8/PEgQKN86iO87rMR08zxbWgHX5/ToUgtkFQP/eHXSigPkBhMRbhsDkUG41bBoj6l
	 GdlpAcEV7mXsCjPv22Mm3LYGEe5MPeXa20trI4OyvHz9CSRaL0ba0Dtxv9ed8pu09L0KR
	 kqL6To0FGcrB4hi/0CedAdnnkVnCRCSH2q5En4+2E3bnLxEN3Sc/w8+2xIiFvoEDEvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VGrPyMhj;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gMWPN4p8;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A034606A31F
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 16:53:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A034606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VGrPyMhj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gMWPN4p8
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BUGqDNo2555376
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 16:53:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=CGW19kiMxZQ
	iqBzNOM8ZLxf+nV6ZwlX3ar1KYXV/Qas=; b=VGrPyMhjXAoJAtWtUeP9CvAraAK
	gf46gx/IN1Nfiod31NWD87uQUYJTwgMoXEt3BQbKixSjI2Y7CXULQFxbIXWC/Bt+
	NNZycDkNYSHntpNibhfXlszZMA0nu29BoaCmolHmSGcmz29wvMoRabDGDQZb7rhX
	DOPpO1sBkj2H64KMbm9FzW3JY0GQJnLdFAuMSRdUcbAtWycHh8yZt0QbAJDDHl9v
	t1pRCa0Uv1eblAKSJdpFZ7VAf5Wy5323CooArWHY9WLJTpT6YXmnHuyiV00q/aGc
	Te9kFoflsQrfRvFoGazldOespNqRxR1++C54Fy2/NkAbqSWLdO/iKsXZxXg==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjn8becu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 16:53:24 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8f246e6eeceso5261244b3a.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 08:53:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798649604; x=1799254404; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CGW19kiMxZQiqBzNOM8ZLxf+nV6ZwlX3ar1KYXV/Qas=;
        b=gMWPN4p8ZWX9f5I3eD9JdUtftNM8+BdHDdyqK2fHMb0s4EpTsbYc40iy/vN7rSnvP9
         HYkGc5TnLkRqYjHIrx/84x3RGRl/2IDZ+FFtKzmsMuKhvLr+TvcMlLI7B/xB+cAcyG1K
         3GPnoKw9bI2LGAZYCKRYiN6H8HF/hQ6Vg/dNjqiVbndajE4OxZ59/gzRAn7mJ0Bm48Pf
         Jd8d2fsWIAhtmrVqemijq3ZrjXDBBt4zMcQ3JdPBxd1315IU3I99nZ2pA5j0iZIQF40P
         yBp+xPcVOxjXuFd+4Bw+YuwTOrgkj9rNDMiSytitu4zkavcmW0buM2NJGFoOC7AVwrow
         9BzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798649604; x=1799254404;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CGW19kiMxZQiqBzNOM8ZLxf+nV6ZwlX3ar1KYXV/Qas=;
        b=jSekmHqENeKxsiXJ3w3IqYQjA2dG+MGDhNu/aRs8UloL7qn+OmeTAgE9mqlcumzX3O
         y2DaTPZRt/Mcl4VK+fv77888GaBmGzQEdCI7uVlqF9D1zPXC9RSjwjaOtQSJuDQB5NiH
         PSqSxCqdxlVhdhPzK8SjlQMNnknxxORuqzRgpGTk7Agv99epootqRy4JMy3gjVC/r9NH
         nYLxscR6lyhpzHPrmDB4vZvk/36jzTFAKR7xwZdJhq0TS2sd2v/LmjQdmMWI2r6hPFCK
         pQoxYkJtEGWzPUtO4UFXjzg27O7+1Pd8yu5H+cU4pQ68ULKqtjEafIakzlooVXAavVsV
         pXfg==
X-Forwarded-Encrypted: i=1; AL+hErE8AbyolUiqCDKOMlYIZTnibh381ogSv2PWkOfpZl+jL6R2Oq6AUnpuehrmMYXOOGXU5+0feazdEKTnbFjq@vger.kernel.org
X-Gm-Message-State: AB4q+uF6/fc22JdmUVvcdlqVHf0Sf86VY+M4wacgUnZvqylOZW+trdVE
	2gNqnW10hbtCJzyQpQ1xNpLvFEoXfligNUk+hcVJUx3E6/gP3f2O1VPfj4cjtfmlo8gkN1Yj0sE
	j3YCK4h5YHfDsWmtwRhc2UnZ0lCt+e+fTgDXNVosykL2xvreqtWKML2GUbVehZNfQgHg+
X-Gm-Gg: AZFdTZc8na3UqWJemSYn2d6YZWpHe63szz5MwxQHJ3YmENqXWNBtzezMnQrCWvRW3Fm
	c0jmneJOn2l71DeaXUzZfAazqD3Fjpd/gKImLHh5nJbrhuQneL2yzpUWAom7VwzQ2NFv8JjyWc1
	uv9EfpG10qJBvOiP+VkfrIzny3NQYHWX8VcVOvTtoBf/RnniyKTTHHLBqoT8kGX06v/jhhYRY56
	liKN8u5m1LNP8tHHdrWFHBelGfvKZyL7yQEg7tt/zQcmXoxSd765QEv99KaPphU9rUxS7JpFiPu
	Pw8KO4EKhTOcDWD2bSosTpf4//Sp1rH5LIWoxpdrmKB8H3gGNhbmBaQ32VkTVqE9F5MFNU7Luvr
	oCa4BoFwXkxQPjnfrGI3w2kUyGk+lvhuOK6zilqb7RSAPmEJVFFHto2W366czyoTYAHPWeIuhpM
	T+LIIo3DYyOICz78ZVQfzYiYpoVCS3J83NSVc7ssnPEpmLHxu0FjpnriplGiUc7FgEMGAMyl4AD
	H8=
X-Received: by 2002:a05:6a00:1254:b0:8e0:647e:110d with SMTP id d2e1a72fcca58-8f26fc01d9amr17729610b3a.17.1798649604111;
        Wed, 30 Dec 2026 08:53:24 -0800 (PST)
X-Received: by 2002:a05:6a00:1254:b0:8e0:647e:110d with SMTP id d2e1a72fcca58-8f26fc01d9amr17729575b3a.17.1798649603526;
        Wed, 30 Dec 2026 08:53:23 -0800 (PST)
Received: from hu-rsargar-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623aa64sm24854615b3a.10.2026.12.30.08.53.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 08:53:23 -0800 (PST)
From: Ram Sargar <ram.sargar@oss.qualcomm.com>
To: devicetree@vger.kernel.org, Bjorn Andersson <andersson@kernel.org>,
        linux-arm-msm@vger.kernel.org
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Jassi Brar <jassisinghbrar@gmail.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Ricardo Salveti <ricardo.salveti@oss.qualcomm.com>,
        Komal Bajaj <komal.bajaj@oss.qualcomm.com>, mfd@lists.linux.dev,
        linux-kernel@vger.kernel.org
Subject: [PATCH 7/8] arm64: dts: qcom: monaco: Extend TCSR register range
Date: Wed, 30 Dec 2026 22:22:38 +0530
Message-Id: <20261230165239.3626774-8-ram.sargar@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261230165239.3626774-1-ram.sargar@oss.qualcomm.com>
References: <20261230165239.3626774-1-ram.sargar@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA2NSBTYWx0ZWRfX4qPdlijC/oab
 Jt2PQ8H4pcvj9VfN8oph7wZXTiv6RYeJV2cu+SXHJ87srF97zbEebmrfIxPV2zRsRE0gh4kUpAw
 ePL66qvZDX8J6UiDZteqToPjR5sn3UZGnuBUZDHxoG58Zff61wmNjEXmIdImJK/zJzPR5HgITgl
 TZ9O6BnulXJ0Mb6GO95ItMAVeIiKqaU1zTFU2rlQga4VqBkYNfizf8BHawnHpaAnIk2fvLXYY65
 NsfqrlJ1KlY7v+YvIutKoEAGbmzeN1w7U2Gz2uQUew7IwFSc8wV3CwD7fhddHENzf4tTDeMOHM7
 75y979p//RVpb6ZthLyhBm/vL/q55WUVQYQCT4fAW7GTeMhpdwTYBo32ux3ItU7WPAOQOZ3JCyt
 8KQpQhns4Bb2bdzA2fo1Rji16iDDcAbyq/lziTpiJzRYmANsge2zMYaBpqdfe1Cz2lN6eewyGvc
 RmqNOHAouBWV7l8Nx5Q==
X-Proofpoint-ORIG-GUID: Kut5JZSyao6GLqfO3kpBjd7sRpmgfULn
X-Authority-Analysis: v=2.4 cv=Vru2kO2n c=1 sm=1 tr=0 ts=6b353704 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=NwvaWw7O6pXfF_AsCtUA:9 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-GUID: Kut5JZSyao6GLqfO3kpBjd7sRpmgfULn
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA2NSBTYWx0ZWRfX6juoSA8jv9h5
 jcZ3dZJb/65vygv/XGS2jT2/cVeHAC5a9Mb4E4u94pVUuQOGpjaOj6UZopFRw6VjCJXrTqFhaBf
 Q2j/xzQ4rKpxPB4JhMR5RPnpqv7jn88=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_04,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 lowpriorityscore=0 phishscore=0 clxscore=1015
 impostorscore=0 suspectscore=0 malwarescore=0 adultscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300065

The TCSR hardware on monaco includes request and response
registers used for milestone communication between the HLOS
and other subsystems.

Extend the existing TCSR syscon register range from 0x30000
to 0x40000 bytes to cover these additional registers.

Signed-off-by: Ram Sargar <ram.sargar@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/monaco.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/qcom/monaco.dtsi b/arch/arm64/boot/dts/qcom/monaco.dtsi
index 074915ed2dc6..a5423d1be517 100644
--- a/arch/arm64/boot/dts/qcom/monaco.dtsi
+++ b/arch/arm64/boot/dts/qcom/monaco.dtsi
@@ -2838,7 +2838,7 @@ tcsr_mutex: hwlock@1f40000 {
 
 		tcsr: syscon@1fc0000 {
 			compatible = "qcom,qcs8300-tcsr", "syscon";
-			reg = <0x0 0x1fc0000 0x0 0x30000>;
+			reg = <0x0 0x1fc0000 0x0 0x40000>;
 		};
 
 		remoteproc_adsp: remoteproc@3000000 {
-- 
2.34.1

