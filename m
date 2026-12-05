Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796480366;
	b=3ds350nM9z/j0DxsIv4/w9s5yd5hs6OonK7cEZOmhbLj1IIyWfzo9s+k6xPe0yfWkgeu
	 QnGtfHa/H0m+tvD2XNkVoE8YLlTShL3AstP8ccu1BoH9O9hMV/fpk7ykCp3S7K7/6LvA5
	 GLGnHc1FeM/aYHyHsKn9mcGrl8bvQqXjOfYjHZvlo1Lx1Gh8NFSVpns0iUi5fX2vTAcyT
	 Z6PYdhtmF5wyeXS6GgDG9j/P2GL6KlaZtKQtBR/wk6fd1y51m7NkhX8tdpCMPl0Tvsb2i
	 oVT+64PXp0QSD3sDTSZ1FdKqukUQrJFPOeAgdise+FHMQSfh2iu/Va3xNexr/T/Wgog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796480366;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=htVV4c3f4El249Hg4zUcS/UU0WwFIczu4XCz3dg9bTA=;
	b=pHGlVtIUNL/WcaO8ZItZs3U3Mdr/4sQ7Cmps7gKB5y2999VxsW3X/xvfdOVjOIixODQ6
	 X1FP/qoO8XL69MnfrCfd1TFxEyhQKNSw5bmZqBnwjmuDnmE8VluTgPkfJXNMX6Kx6AppK
	 m4H4CxyDutm29rida8icbquAc5uJr3qe4lNQVA7nMw1z2rvwK8jOPlVRArLeOCPY5aKxu
	 grOXbjbFsVMMSpP+/sNsgNkmt5a+sSN2yc3MC14Iall5EBa2z25DbKUOWjGD/yzLm5Itt
	 dNyY7J/q663yqXv1J1rRpsIYSZnFAiOtXPNojpIIpZr/6gAH182LRgURrpo6l+h8v1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FA9O5w0K;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Bt2tqFws;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AD01606A322
	for <linux-arm-msm@vger.kernel.org>; Sat,  5 Dec 2026 14:19:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AD01606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FA9O5w0K;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Bt2tqFws
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B5D61LU1371639
	for <linux-arm-msm@vger.kernel.org>; Sat, 5 Dec 2026 14:19:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=htVV4c3f4El
	249Hg4zUcS/UU0WwFIczu4XCz3dg9bTA=; b=FA9O5w0KALv5+Taoh10wCKA1osW
	XctsWGfwVRiDhpgyRB6QZI/qvkgAUlD9Dv3W5nu5Gw+LMPx/dPIXsDi+6N6HLIdb
	16t3PYpCFlOeGReDH8hH/RC4wY7u3Mwl43wIaK0JQv2KopJkOGa5UKzEKBqUnbH9
	7f17bOuR1J43AbxAJyWBMBpzaKC+8Pf6rGck5sZXuqHtcFOuJGBzMO9Ijhx0bI2j
	uSmbTzykGEE2UM7cRTwXMXrL3j3TqpBNpEqPvYeW/kkwrBF8ICtCrPHrQoZpKFW6
	VjMayoDwPN67M+BRzoW/VaZYO5L/z3pLm7UQc/x+jAclgo4MkThrIGQuxOQ==
Received: from mail-yw1-f198.google.com (mail-yw1-f198.google.com [209.85.128.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbnj13ye-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 05 Dec 2026 14:19:24 +0000 (GMT)
Received: by mail-yw1-f198.google.com with SMTP id 00721157ae682-8b4ed72293aso25976827b3.2
        for <linux-arm-msm@vger.kernel.org>; Sat, 05 Dec 2026 06:19:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796480364; x=1797085164; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=htVV4c3f4El249Hg4zUcS/UU0WwFIczu4XCz3dg9bTA=;
        b=Bt2tqFwsBajdjxT6w7/2uUGtO2XNzwnzTIXF5jPx9XCZZslYMachxX7FlQ3OCuCfz8
         sI0tSKEtKVw+SEt4sS04p4tYSO1oVRg3zqjV1Yrka+tbsLpt/vvOJJHDfTzmx3s1KX7a
         jxFsmKW6en0rCQDt1uD8APpgROj3MTgPJ0iwpu1Tw2wKxTsXikIeZX1Vr7iHkgJVIfoP
         HooKITKpHdVbndPkIrfeVXxzBk5toBoIZI54GZFSKLF1Gt9SiDym8YOtjnGxWAPtm19Q
         MXcbbr/ynqX7PrfnY6hODfj+bR4x2Fge208lnRnij6UwS2H+ynFTNkOo9PIDhSgXYBmC
         re3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796480364; x=1797085164;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=htVV4c3f4El249Hg4zUcS/UU0WwFIczu4XCz3dg9bTA=;
        b=LucOFRxKKXX2D734AsCDZlZXQhFqzEcFmv47o/p0jboFt9z0AoRlqlHXQswby331Q2
         SbHrx1JJvEzx4+q9Ipf7+cqjSEcy6M5gKSoRTeckVMAzSNThgxLzpkfwMRcVuv3NPIFG
         zK8J5zyfdh0ImZnv6/kTebwfzj+bjBxeVaYdyvHnIQErJbASiDl/30fMcvrio+bzPlSr
         EipekBkikCWzJf6hxvU1jlpv+Z0Ye1CaOMXkeXvjW7CIqffLS/rI5MhjehVfb5onL24H
         4Nvc8hTyj84p1BtnO+eRnkNs2ct6oa40OJaQJCSOo68jXav8Cyw9xjpM03sJsyFL+ouX
         yyPA==
X-Forwarded-Encrypted: i=1; AL+hErHayCx41z1O2WpXQr38k4i1OBvSCsv9tmFYeHSgdALIh4nU0/zgk/tVvzh9ZrIMeTCing13//hMypVpf2RB@vger.kernel.org
X-Gm-Message-State: AB4q+uF5FC32vm+TZDJ2pHxS3l3n+N9u8Ze7sauloBZhJLyctJYWZnvJ
	B/mixFSb+bm1Wa7OG0Wv10CY5gdFr17xSomgzHkh8JDMZ3Uzz9fhn1BarD9Cm1w8HGjBQGyvIJ4
	6HX8iG+gaPfk4EccQ2+gs9lNrhgQpAlls6fWkOYAh5eKYKIuDubosq60tW5FpgZ1ZR1b8
X-Gm-Gg: AZFdTZehV3/YGiHjJmecb1PuesvNQ9IdEpeK5hnX3wQo4Vrs2yb378tNToc/ZNbuydX
	Hgc4CQInlNU5DO2HBgYp0WePruKv6gy9f7vikgjgzWOv8v/KmOSHtZ+F69VS3fxuN2d8xlEPhoe
	pa/JmqXKznoBfz3SRekcMoMqYUqa4FSP8OFGAAQWKrce9pgzWL2xBHJnuNcPxNXzkGHuwkuSDjS
	CINXVulTKYHgjWLPZ7cHXstH5gmD4/oiXQswMY5X65b+sIgx44ymj6eyrEA9Qp5fjuWLBaeCsKb
	NlU+voCLc3az4Z/K3BuZS0vuH18S934Dkcik0XSnV8sfaeP/221jgtGdMDOjcIbfvHuREHKaVQ3
	zEY7Vh6iz92AtiErBcnrcVyyZmiDMpu00g6gUrkpPNEXcR+SUnyD/27UkOf+QXNe2tFjuk9nnDi
	hN3Zi7w9tfRF5Z1MObEX98UJ7gh80N6FPRsw==
X-Received: by 2002:a05:690e:439a:b0:67e:63cf:63d5 with SMTP id 956f58d0204a3-67f7248645emr1198979d50.94.1796480363971;
        Sat, 05 Dec 2026 06:19:23 -0800 (PST)
X-Received: by 2002:a05:690e:439a:b0:67e:63cf:63d5 with SMTP id 956f58d0204a3-67f7248645emr1198966d50.94.1796480363504;
        Sat, 05 Dec 2026 06:19:23 -0800 (PST)
Received: from x2e.lan (108-208-224-205.lightspeed.gnbonc.sbcglobal.net. [108.208.224.205])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0cd2afc5sm2278121d50.19.2026.12.05.06.19.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 06:19:22 -0800 (PST)
From: Tyler Baker <tyler.baker@oss.qualcomm.com>
To: David Heidelberg <david@ixit.cz>
Cc: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Stanimir Varbanov <stanimir.k.varbanov@gmail.com>,
        Hans Verkuil <hverkuil@kernel.org>, Dan Carpenter <error27@gmail.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org
Subject: Re: [PATCH] media: venus: core: look up static codec nodes among children only
Date: Sat,  5 Dec 2026 09:19:20 -0500
Message-ID: <20261205141920.2626417-1-tyler.baker@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260928-venus-of-node-ref-v1-1-7579fb84445a@ixit.cz>
References: <20260928-venus-of-node-ref-v1-1-7579fb84445a@ixit.cz>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDA1NiBTYWx0ZWRfXx3v+nBNyppIL
 1+TWL7Xf+VgDgo5+4dQIQrWkTgjk3zInfiNS1FohfRI4JJ9k8d3X7r8ChpWpcRE6uJkHMX+dHf8
 JgjRzwUbKFigBwY0orVUs+ruwPegrjo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDA1NiBTYWx0ZWRfXwKQGW7NFoRBa
 WhgXFEGsDo1kJ3P/+clJ75Wh4vnvLCGsfQd6CwjWMyo8NPU77Mg45y92afgClrpQNCJO6nuogMw
 fT6AY2xhQil/meHUSEfrCii17WuW3zbn+AtwIq8lVByON4aQvo0CoBWFCKHsF7FG0bLzxKxFeoe
 o8q87lo6cqXePnNF3hPoW0+cNU05KNze0JC+FidOxbG24WRJ42lKgyWVxKqLJx589IdBjkOkLzd
 Kiv7LrMusaKWHTyqLZrTib4qMHq5dM1yh+xztL08vBKuvY/2XHEDHGEOSGcLHDTfaWZRj8Ccb2e
 AofDUkTu68xGbIlyBwDA3HQL5WbSIKS2AJoNo9NZY264XTZeJ1Gvahgj68q6CER187nQldYQN55
 EuGoSAJm9wBirL5h+pfw6w8RU7+p5X/he/Kqworlbde31Ulv1zh8S0RetRZQLouMsNkWjfZ+jBV
 OZxB1NNL0pAHA5JqwlQ==
X-Proofpoint-ORIG-GUID: ho0kbAun2l99vuLI0Cx_ADispVK6pcKu
X-Authority-Analysis: v=2.4 cv=LJbz05W9 c=1 sm=1 tr=0 ts=6b141d6c cx=c_pps
 a=g1v0Z557R90hA0UpD/5Yag==:117 a=PFxtTy0squD/fJwW5Be2sw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=EPkoLpHGQP8tqR419VkA:9 a=MFSWADHSvvjO3QEy5MdX:22
X-Proofpoint-GUID: ho0kbAun2l99vuLI0Cx_ADispVK6pcKu
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 phishscore=0 spamscore=0 suspectscore=0
 impostorscore=0 bulkscore=0 clxscore=1015 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612050056

Tested-by: Tyler Baker <tyler.baker@oss.qualcomm.com> # qcs615-ride
