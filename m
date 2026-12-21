Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797858638;
	b=o5o6lUZdsusCb6YTsea1QdqAGOq76yXqq0nnWDZDta1GhtfRhqV4TbE88eEutWb1IcXF
	 /m3ywqyV6aWD0+z0wgtcrEBUjvp8OwAf2SmvBeTDy4MP+9wjAA6t1z+LwPfivTLLzsdE/
	 6qk8O21npUdE0O7EgJtw+Fxakesfr7vQb7gHeVCNbVHccPlTdH4GBqFFpTukwb6lIxBOd
	 g2E4D3TQmIHLAUybqxy+9EDKR9BCl2v69dG2Guqx3gRXzIp7jQrF6iAHPItzFqXJn9SZ7
	 1160oAKjV4l956pJOs8SHsfAV7H73ZFFohPgEqZ/ZdHqpc+A1C52Hb5rg/t93zfa+tA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797858638;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=SYepDQ3KlM90v2o77BHakUqcyvPzmBnXpM0qWZasThg=;
	b=XX9mZSwYE01GAGa0Z82oSdb9b+fMiJY6kjF/k5LuLo5HEmmMhnAsOPP0h2s8EkDzvP3G
	 YWAHJAVnHEEXX3UNC+HelhlzCyYpUpsuqY9us0msFSi/F3tTluy2Rk5VrNm8l+pboOxt5
	 8TPidXGQWVo7NBYlkotfImAjfua7JXzKZuSGTckUe810zVimvsw4gSCNGes48YaDp6mnQ
	 1nzxVk3ho8kvl3o39vUVaYqGuvXRfbr5Cn//QtFhB28nBe2ATIUlAxYlYqoiu5cOsSQAN
	 xidQRbXSG4r6qx1oCmYVAXZokzjrOYmpX5JJqClsM1vAhel8sT0YbdgAHtoCp+NIMbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nahoYlbl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BJfWx8k9;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B40D606A31A
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 13:10:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B40D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nahoYlbl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BJfWx8k9
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBV5jX095662
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 13:10:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=SYepDQ3KlM9
	0v2o77BHakUqcyvPzmBnXpM0qWZasThg=; b=nahoYlblg3YtP00HNYg9jmHoktG
	NCMfQy9hq/Wrytdp5CIxPW7rfkze8ilaowvEaj3X9ffA3ZIZGIaL/8OBbUk6WZHW
	8d2lXoKELnLsHIem/batvY/QoXCnqgxr6Wl33Um+4pSeEdJbgksEZxFqvqq4O3R9
	Mv1UhgV5qgyUNklsQbu7QHVXRi0yxhrfoDoEWM3hoUDGGuzsDTmlPoNZEZX3ZH/h
	A02DzueXN7SqTAHCCTZjsZKL9TLBH1StaJ10sqxxi58WHFeBXQFjjJJTRr+rm4cY
	KmBK25v1fWgBfrp7OkyScppMMf57VWjrrqN/z+gC0tA76JrbqjJcIFeonDw==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy2ahaa3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 13:10:36 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-341eff9e381so8652658eec.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 05:10:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797858635; x=1798463435; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SYepDQ3KlM90v2o77BHakUqcyvPzmBnXpM0qWZasThg=;
        b=BJfWx8k9DWFJC2kxsi6WZDiOx+hJ88bSkrJBv909x1nBll+cq0KPAcG/bX8ibR8G4d
         f6sdcZuQzhCWusxpd8HFW6zBj1D/VXL9xCMIEn5xVpYv6HQodMlK0ebafSSn0O9fCHII
         OTdKGiQHpSHtPCkFR4Daf3C9DGJ/PK0Z5kFPTSyNuLhU2HhnQpnKRIoAfL2z4WTDoeVh
         HM7aqmha9lNSjRD1QTszpWMj8rmkFFmy/5Hp6t6ZgsWM+2kc8gHfTbwvZyj5sPBPgLIh
         ULlR9cAysaW6m3czSmXgJQEevqFA9MyjYQZWzBfT+Yz9/Yx/6Vuagd8ZscSifkxJlqDS
         fLOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797858635; x=1798463435;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SYepDQ3KlM90v2o77BHakUqcyvPzmBnXpM0qWZasThg=;
        b=epQaiDx1AXKu2NFElw28cSCeZ3IuhsxK/erZq/lOu7g/Ru2mNR2ToAI+OR77nkQ+0N
         zwASnw7OvODh6pm2nHvxMXXEaE1jdaAtjRdwlhBQ18y4BwRLj5ErzdAszuxZuYWgZvdP
         UDzbQXVTc5kZAwVLTC2YEWoVlP4y+pLcWUzTsGFS51D8skQaBbnevuQrmTdYza4HKS0K
         wUh0K4ERWOXlHHhSwupxsxDT9NbqQ5xH23xuKg4NN2Lvw6oQV6Lbl2Tofn/TzDKrMSyF
         8LlbKUz0AcqFwjCYsPDKBtZTEPAHX2ERtCGigDLWkD8vxMbB5t0zpsFog/+Qcxhp6yo6
         xgPQ==
X-Forwarded-Encrypted: i=1; AL+hErETQ32aoQIkw4W+CNmsTGoicVIA0ZggYqkCqhuQbE+hnAxzTsXKR8FIsHvVk8Hjkbty3u3RYdWpQNYxSxpR@vger.kernel.org
X-Gm-Message-State: AB4q+uGi8iHfIXxjmVXZnGc3JvKn9ibhm9B2T3OXTZ0HJ7Scrn/bYVLH
	1nTPe/axUb/xXOwEGFFLq+WePoOegad1FZuY8y+gBLtuo3/CTBvNCi6hx3W9u8Hwu6eHCoHhnFm
	Y8vctmRofrvGFSeP5jVfM1mUCFBXpykUrCI9TXRr+A3s42UQgrpvRYvf8b5Z4AdLEjp79
X-Gm-Gg: AZFdTZf1V2hpuywVMaq7zuGN98L5RsJLv7wPVhc96HolUONXRkvhkrSNrmXOuj/X2sW
	64VOiNa0vwAkqHZD5IbgbcRjTxWxFF9NXaf2QrWhLZrUx2WgfFQdxC/183oCbLmLLlk9+crI/Ul
	GG+741hz4BpcERB3mfr14lxwdqPqX0FRP5jP1nSLtYDXbjP0Jkhref2TvAd7mPwChcyGUmoeTY2
	I4XEJCVB7Cftzc11EL3RJW4qh58FvHvNPCF5N4qtvLvpl1Al6hsNv0SGOy7eYVfeEMqTsYzbGno
	aYaKWycoIXjqNXwkBy73awNpyth6VTRDP2TnP46s1lqNz+vpuXTGXbXUr/dk5XH47XrF4hqNuYB
	8dQQ7cWLeZMJcD74HY17WkSejWFDFOe/rPKj3Jq8XJ7p/V5q/lW5tSk2zh3duu58c+SWzmhAk5n
	4tLizsDXSo/bjD7ZjghrAqh/3e/SW+j2Q4Q5MHQNNM05A=
X-Received: by 2002:a05:7301:6506:b0:387:52b8:e54f with SMTP id 5a478bee46e88-38a9cfe8bf8mr9240725eec.10.1797858635428;
        Mon, 21 Dec 2026 05:10:35 -0800 (PST)
X-Received: by 2002:a05:7301:6506:b0:387:52b8:e54f with SMTP id 5a478bee46e88-38a9cfe8bf8mr9240671eec.10.1797858634790;
        Mon, 21 Dec 2026 05:10:34 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ad0c3f7e7sm1301970eec.15.2026.12.21.05.10.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:10:34 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        Anandu Krishnan E <anandu.e@oss.qualcomm.com>,
        Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH RFC v3 3/3] arm64: dts: qcom: nord-ride-embedded: Enable ADSP1/2 remoteproc
Date: Mon, 21 Dec 2026 21:10:07 +0800
Message-ID: <20261221131007.639348-4-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221131007.639348-1-shengchao.guo@oss.qualcomm.com>
References: <20261221131007.639348-1-shengchao.guo@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfXzA4MalLBRZPp
 2sMV+Sc+aEt9U9w71bAgNUKFDBScpHYcJdmvyeu6iqEMcYAEHwL8WD9HGBHUixp7OYMcexnp7Q9
 KU57oySukDIVWrXWCLkdne7jCb9TTkE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfX9ySqKFlRpzJp
 huMPlWTquDSRxguzhxsiS8NJS2RPJ8EaSt/XpQ3utC9Ok6ZeiXPbLLGo1F2NQfysbyplVcLuKO5
 HevAehw8ySZrhrpYVOrkWQI6cHMl0Z0w3o9Br3GB9vbDVjHDTdlSj/4csFrqWjeMc9l5iFracco
 ulbC6XdP0WU9NO4Zb8ogaBCMXsez/tyARP5uilDXtPyWlSZX7WMKEzbfMozR/RZxsh13ee7oToV
 aDI5F0PWYTTQFlc9KuAe4yXytjcMOryGrzV3gYITJJ4Rh4VRAuiwAtuvKIhZsK4p0/eI1eRVsIB
 bu1dGubia4dccnIyMroXEwsa0VX0K26sl2YbgOTOVDk1IxZlrMRLOSUHziDtdKETQbswg8ZV5Y+
 J50BE6lfg0mdk6xqrktCHkc52TQ9URRnTkOJYEEL/Z2ezBlhLkKTIfEyWfFgeW7h3WATSGSm16F
 eqCinQjRxQusCLeutSA==
X-Authority-Analysis: v=2.4 cv=RLkmjIi+ c=1 sm=1 tr=0 ts=6b29254c cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=f1cM6hnKwqX_T7CTJdoA:9 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-GUID: J_pxMWVi9AIT_4sU5hJBrMhn7Ge-XMkD
X-Proofpoint-ORIG-GUID: J_pxMWVi9AIT_4sU5hJBrMhn7Ge-XMkD
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 priorityscore=1501 phishscore=0 malwarescore=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210031

Enable ADSP1 and ADSP2 remoteproc on the Nord Ride Embedded board.

Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/nord-ride-embedded.dts | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/nord-ride-embedded.dts b/arch/arm64/boot/dts/qcom/nord-ride-embedded.dts
index cc1c39a1680a..602d0197fa3b 100644
--- a/arch/arm64/boot/dts/qcom/nord-ride-embedded.dts
+++ b/arch/arm64/boot/dts/qcom/nord-ride-embedded.dts
@@ -803,6 +803,20 @@ &remoteproc_adsp {
 	status = "okay";
 };
 
+&remoteproc_adsp1 {
+	firmware-name = "qcom/nord/adsp1.mbn",
+			"qcom/nord/adsp1_dtb.mbn";
+
+	status = "okay";
+};
+
+&remoteproc_adsp2 {
+	firmware-name = "qcom/nord/adsp2.mbn",
+			"qcom/nord/adsp2_dtb.mbn";
+
+	status = "okay";
+};
+
 &remoteproc_cdsp0 {
 	firmware-name = "qcom/nord/cdsp.mbn",
 			"qcom/nord/cdsp_dtb.mbn";
-- 
2.43.0

