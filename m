Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797407274;
	b=i+YKiePHKrZVcKbabaQWHlCMrH7FBp9vZ8se4xgMmden0L9EtuOhecKEmn7TxZ+GpYsh
	 Z8ys6R041n/7fxUlyFsmMlOq+fEXnbjuhZm3/boJ5IDqbUMIC4inlA7GLnOZ6xqN4WJYK
	 w57i9kqAnB7z9++CvfIfRE4u/wEaN5ebpqkSJZgr83PsnBbiER4qWAN1L0Pz4uL1knJJw
	 jQnH7SZ6Dentpi/+tax5S52nuHZ8ZHZOFQiT5K0HuVuyYZKez6eF01Iw+CHYsBcchidgE
	 w8YAGQ5OHEVaqOe5/9u6lB0AKU9WV/ZHH9/cNRzof8+2YMevaiVDwFFbr9w1NYGwyUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797407274;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=dwov+BXiQs9TiCa5fseUjDJ5rrhc1QDnnI+jkvHoJlw=;
	b=5aZJqWE1+crviAeeL6O3jbcIaQxw3pYnpu8jJ89T46UQAZh806YriYWichOZJj/UdjrO
	 wJF1IMm0zOiD3AeDrJpIdRfi3miPc8AxeTxXfGMj92RV+1b7dFppMYQLveG9M6H0RswC5
	 Q6rrmUHJ06V+ilDow7oM/+eo8CNtsnlFg0DO+8u5VhP91c/g+3Ks6cw6uTUpoP3fbUaK6
	 0I1YotAsiNzlmwJi7iggt6M3oCJ3lI+Kpfvhc7YQUM/Ma4xDwEVVVhYO6xw/AaRElRx+x
	 lrdNHHnap6ri8biq8XaMTdCKdc6A8Z0JGuh9ywJyRyVgEeOUjCZ8UvDO75A/m+HH0Tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=G4QP0848;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="gqj6UWG/";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B710606A327
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 07:47:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B710606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=G4QP0848;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gqj6UWG/
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG7QcY51744287
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 07:47:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=dwov+BXiQs9TiCa5fseUjDJ5rrhc1QDnnI+
	jkvHoJlw=; b=G4QP0848sdLgBt5//3BDEqE6fHviP6tvbWpONh7MQsRpHD9e45s
	S4uW8QDMKBn7QFLF7qVi80TvFUuOeTnbW5H62bvSMQ9qqmTI6BsuXRzgJYeZ6WbH
	u6vEcmz4N38YQtfzRoXdICeZOWp5WBJby+gS0JTE8lNVehFPK9Vz3s2NAA/T5yrp
	6CKCwZ61316/cdvoXzLNavhL13O9oZuoFapdvONaf18SqTsCBNePaoxXpeMPStPw
	8H+Xmloe1IwpnxNh4CEG0lIE8L1GB6JCbsSnm2iR3Yr/cVnqBXskW3MNEFCO1YyL
	fKnCaLvLm7cA1SNQbMSHfwAcvsm++Z4NVQA==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbcftk5m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 07:47:53 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f4b82a62caso3416685ad.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 23:47:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797407272; x=1798012072; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dwov+BXiQs9TiCa5fseUjDJ5rrhc1QDnnI+jkvHoJlw=;
        b=gqj6UWG/AgwcYg3YpRNkkpr+IDECKhXzg7xQEPu5WJryvZ/FDaQDeERyWuE4ux+aD2
         Jlo+O4/8KsLifTl410NyGX8cVRAYY7MOZkCmzcOq1PFKTac40MdIChwmkwBfJqT4KIHT
         NA0IHwongypvt8++krEzFsx1Es60aPQpirgIbvCRtGWFPM+dHXLZYWGFuXYhFT1jUoPc
         KHXlz/QJS7q01qAf6k/803lodspiWD8QjmzeClJHNZcL9EQPqiayVkUm5nMKiSaELcMi
         siAmjCeV1Zdnhe6aKvGsTGkvOiKyjz17GQ+pP/uEKUjIMJ2W868D3q8sMjyB6lnW4zRy
         tgxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797407272; x=1798012072;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dwov+BXiQs9TiCa5fseUjDJ5rrhc1QDnnI+jkvHoJlw=;
        b=R0I5efRaQK9qKeX9s+U+SeIDgVNmnZXBgfqd03joCNauzuzUwCk/04IWUFS0EoM4qW
         6C4In3HP32xPCd1MYR9Grt/l6JB481G+vKMwgOzjXaczEcD+3S8iJvi8IDY0g9RcTUeX
         b2u93Ic/hkghcwyVNHyDXV5HJNBpcdvbndGO5K0H6J6EPNKeM40pEmRyETe0bDRwFE3P
         jOhL5jEKWZm4Mv/NrBpCyX8jENMp/haPmM+N3igr7ARQPrNN6yX7Xef6q2PHc+MSXeB5
         D0GrRksueaSC8JFlHekXdxVsfn/IqR/0JiKKZO0PDYkzFdmWRb4uqQ4qU97//LLsyrG0
         ka2w==
X-Gm-Message-State: AB4q+uF6DIMn1vwHOyfccUOvJIY5euAyoOGuaz3JcoD/6iHLHhhJ+6wb
	5JmTCYiZeOUSYupgQGRL0uCepbrsie3sxSRAEwNtIjvEcnqtlKvVhN68cE/g+0/ZuaYFLUAlJ1e
	RNJSY71ozOrAWVm6s/bPlzG7SQ0FU4a4VEvtNi+HCTC/MgQ0u7xbtakpGLdmHuU8HqqRt
X-Gm-Gg: AZFdTZcxYXheQIFGVgdW3EUwq7n9WityckMjTiOFwS7igLe/6gyXqTjGiEufq0H4HQG
	KO1mv3wOB7PUUI8QYMRVQk9vOMv0d1gmzrfUqj8H7zC87l6uA77aM5dLV3/8lW3M5gQCAcXq5kI
	+I39p6/yZmrZJykEGeviCb/JqT82uq3cgf4qQg6flPYxCIY8Xvy1WUYgZVjWYoTP1jC4lP2jUtX
	cn7bGe71Qku33oab8tTS9aeTMSI7Z6tvNhrQBoOmu55EoLJMje63fphz8m69S0BIyCwe2/Phn+I
	XkFAfJ6qo6mDf/0GF7YYgNVHuKnW9WMwXSR1AKAZ8m1xjycHajrvRgNCoBwJ3tmFHTck72U0Vst
	y0Z3yOTaoiyTZDmVsN85xkanIlhvil319wV60qvJSjngiSTNJbqHryLNkWQQ18o3Q3nxaizabkw
	Jqd6wMzhnqnRplgsLWwtadp48z5+Xk3oAsjpVRuEvLrY7sGdjEAEmilYiIcqCLBY62Ds44yyK9q
	YXU4g==
X-Received: by 2002:a17:903:1b2b:b0:2ef:ef37:bc50 with SMTP id d9443c01a7336-2f51f2e9d4amr28475125ad.2.1797407272095;
        Tue, 15 Dec 2026 23:47:52 -0800 (PST)
X-Received: by 2002:a17:903:1b2b:b0:2ef:ef37:bc50 with SMTP id d9443c01a7336-2f51f2e9d4amr28474855ad.2.1797407271566;
        Tue, 15 Dec 2026 23:47:51 -0800 (PST)
Received: from hu-ninanaik-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a28e50sm38976095ad.26.2026.12.15.23.47.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 23:47:51 -0800 (PST)
From: Ninad Naik <ninad.naik@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Robert Marko <robimarko@gmail.com>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Praveen Talari <praveen.talari@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
Subject: [PATCH 0/2] dt-bindings: qcom: Update SCM and QUP wrapper for Monaco SA7255P
Date: Wed, 16 Dec 2026 13:17:41 +0530
Message-Id: <cover.1797397676.git.ninad.naik@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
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
X-Authority-Analysis: v=2.4 cv=C9Z8WgP+ c=1 sm=1 tr=0 ts=6b224229 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=4SZzpyAzBhDKghsSNT8A:9 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-GUID: CsKFJEMsfD-2nqqBhaIv8JXLQNntLmrQ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMCBTYWx0ZWRfX8CVqRca/sOCC
 BzkX+42tOSuhl5Hwyl828SZuTqPjQLGX2pE+jdlDmff5I6qaPG9C8BfcZXogGTdq+EzwkIcX8gS
 0AD2izMe7WzCkapEDDHsPyoHAZV/ep2wFVsSrkwXeONFBNXg75kIttngHYi4I46+2Pm5Jtk+O1s
 aSa3I0foz9P6kdaeaiDplDKxWFkKtDuoPtsYAvhUjdat93OaM13HIbHOgBZSeV0rHmmOSMP77k+
 2VI9+2pt66fTgCU9/RZg3+0/I1SqFTMxb61S8OYAVTjedjyNIXHNcnytMYcyO0FDl31kVTT8D1N
 OOF0shdDK52UQAXkla+5tZBWIC2Ez3KoeW+gtcrlAJrEGdJivEhVJbU4ghPVUOwKRhL319ybihO
 K8YD2nG+LeKOAJCgx36qhzCdAiqo3sLlfKhTsInPpTGqUl/fqOsKaCDipfjaxESX1DT5NtpxbBL
 TsEHSQwMFDhYcMClylA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMCBTYWx0ZWRfXyKUq/XvuzK++
 vKrQuS/U9/kOGvPF3xGTMDza4Rn+cgYCZPaxiASGJHvB8DlBASPzAUtd78ngLHzcBDk4FK+53aW
 NhOivq9nll9JTrPwBxpWhieUCMEIwv0=
X-Proofpoint-ORIG-GUID: CsKFJEMsfD-2nqqBhaIv8JXLQNntLmrQ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 malwarescore=0 spamscore=0 adultscore=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160030

SA7255P is the GearVM variant of the Qualcomm Monaco automotive SoC,
where firmware manages the platform resources over SCMI.

Allow memory-region on the QCS8300 SCM, which the GearVM firmware uses
for the shared memory bridge to TrustZone, and document the SA7255P GENI
QUP wrapper.

The SA7255P device tree using these is posted separately:
https://lore.kernel.org/r/20261216-monaco-gearvm-dts-v1-0-39a5230075c0@oss.qualcomm.com

Ninad Naik (1):
  dt-bindings: firmware: qcom,scm: Allow memory-region on QCS8300

Yadu M G (1):
  dt-bindings: qcom: geni-se-qup: Add compatible for SA7255P SoC

 .../bindings/firmware/qcom,scm.yaml           |  1 +
 .../soc/qcom/qcom,sa8255p-geni-se-qup.yaml    | 20 ++++++++++++++-----
 2 files changed, 16 insertions(+), 5 deletions(-)


base-commit: 25e3826fd0e2526f64bf8b664a2da5ea970c2ef0
-- 
2.34.1

