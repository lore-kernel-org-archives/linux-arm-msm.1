Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796279862;
	b=PUW8EV/GFSKqePtPg9lGPTDlteWCrEuMy2SuMZb9xORD9xK0F16j89LCtRgpU4nad73N
	 pvy5XoEstuYQafVKE2yLjaygA41N8i0IsNgBUz4rjqpjBGZd99NQinidvTe0dYldDOeYq
	 kXHBqp2E1NcImSNDfLhEN4elHlg4caZJ9BY6AWPFj1JIVqYX/n1oXhJw+OrpIW8qMWjsb
	 4hld9kywNwzHPyQiuoALLokle+ZC4hVW9IltqjHSuk95rJmWNaGukh8BPD4bExZDJNudt
	 cQbhkXzv9xtZwdQADioprv7o7gQ5hMHnKXognwWOrEzh8vCl0usc8+WksfJiQ+nQfcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796279862;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=JXAkLHUPXqMvC4dG5QzDij+znVEj+9qtQ5ecH/uDvtg=;
	b=kf7Zr7x+cWKvLbrQPk6QqNdJvTtIRvt9OK4894I4V/LUaWYlPAk58/Y7lMhNEbFfkS56
	 YDLULWEHqZJyTPTYHbG/11wo0ITEpbbdBCVXJ2QViiYyMfgfgLrkZm8K8muFzBhd+iH4w
	 P8k6c80SDABrPc14MtNBaOo9RMBQ4gwiPJU3cnUAqReICUcJ4WSWXkuUrAY8IEiuhg7mB
	 yC1dYk2BnlrpK7IflmvO+iy6k8F4Ah+BajriXfgae6p/DNZKdWc1Z1sLqv7NJMUSPmMHv
	 XjKaarVelg6vB0ej88La53iPOjtPC7hl91FX4q2HJFbczbWQubGkN7y4iggMlZ8AO5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HU5Bhc45;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ihT0eGUB;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C205606A32C
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 06:37:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C205606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HU5Bhc45;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ihT0eGUB
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B336KT73395255
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 06:37:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	JXAkLHUPXqMvC4dG5QzDij+znVEj+9qtQ5ecH/uDvtg=; b=HU5Bhc45tSK57cBd
	nUO28LXQb3Y7qA9k6xubJxIK/GO949ccMZP0nmUTF2BmQDy0DcSM684Y73C7ABFO
	8mTYlImXHD9UxQ/u3RTtimFyr9D0z+fRT9wyBZNOH4pr9qef+oGUrxyus+6mi9bK
	XmIVhKYt6k44veGMxfwNOhvg6NjU+xOAHWFE2VRWHyawS7FFEhJkt9W3A7pyJHo9
	FzttoMJkK5Ee5Z/OIQkIxJA7kNKbej0jZN6lLDSLJu81fnrKC+A5tYClajM5Ew5T
	w55LhmsQ5f+znB5ynvCD+AbAXvZnou26kLZgG5hHeRnx+WeNiVFcstil2GeVlSl4
	l27N8g==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4janr73ds7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 06:37:41 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-341eff9e381so20916049eec.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 22:37:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796279860; x=1796884660; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JXAkLHUPXqMvC4dG5QzDij+znVEj+9qtQ5ecH/uDvtg=;
        b=ihT0eGUB41Y8d9LwQOrQczIjIQgOz4PyCBVOZRV/9bQV77uTQmggvz/SKdw7k9V+Vm
         7z65+RXBKQSHARrHIJy5fz4vVeAXq5RpOJfYHGNetgitvIbnOAwulOopUGi9F11ira2Y
         VNY7s/IrmvBqHVj9UiK8TXIFKlpyaABsrR3xov1MteTJ/AF4bdo3Mc4NndRe0T2oP1qf
         N4h4fDQOrGdTzQ6XYuZq8THHI50fmEE1jY82kgbaPS0kdd0hA8YWRa0Av7V3spfZ2hKy
         G9nsIlvaGemEnKHwSaXk+RdAU7uC05Etkc423lHp7dqvpfy+3PBB/K9ZasLF8itVYoSq
         1ICw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796279860; x=1796884660;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JXAkLHUPXqMvC4dG5QzDij+znVEj+9qtQ5ecH/uDvtg=;
        b=xcLr+RNnzPb3KzckPJ4k7ZApkTcmAMW1BcgW46io4Xjm7ZBQSjiAqgnrAr/G83UBU6
         ZafXJWNErKhb1J+V1mNiQ1RLojvIWBLJ7ZnOjqW2VvN8+qfn74rgakS4XgvTimXtVFwZ
         AM3XjWqFdPLvOkV4kb5UJlc4ydJcfkNF7IWc+Hk4SQXI496un/+bP7/cK47zQA93jGG+
         IRh8+TtdIFyivJKnUpMvOivgsKcDlZ+zSkhTekEOfu+ufEtLN6AiLoDIuzCSh10H/Hca
         Rr/Y60Nw9KQdMV8yVWxS+/xswLdq/42BsRN+TWfmKzc+qph3bBkK0Va5KDQT6RuL1l8y
         WtsA==
X-Gm-Message-State: APuU4Z+LsLqHs3/BLS/swJdF03MJS9RV1rpzxDsCWdLTWDV3k0dA/CPN
	5XmgYOj1hDgmM8V6niHQMv5DQpIGrsSgEQyHj1ENLMqjwIMSrlRVHXI+AIkb2FopDI97oI1S6Bo
	UYVElznBkyBq/qjpBtWD/BBrpa3WxdeLY7rXzevTeesB/UOKWJ686iZjeoXgpyhT8iUeN
X-Gm-Gg: AZFdTZepM4B3cQxfsyQvxQpJ6agjC5oJlO26Ci4/uZQQZkTMIU7eN45jYPCEt/3QMNn
	On66VsIM4VhaZ6ETesIM60xz3NSPzIcR6GFZRuJyahrL4bwO5hqPk7RKG4XDPm/kc27sSghHmll
	Kv2XKMwg4vfAMOarl5rjnm7vJpuoGGmzGlMq/6f7EqUzkDqGjXh7/swb68qZ4jTKs9MHBhwSUMW
	BHhzUzxD5LF0P8K06G3CmaRyOqvdPMMTYZTQoTUuo1C5pbkb5C72lGqv/5E2ADdfFkDyAAWRluc
	KvbS73ErVgKOxn3Wn0NhpvaR03vXfqR5RMxoXsfTPmjTspevWogF2Bt9ASPq1i/6206OZASvbgu
	gHjU6cRKSH7MKBA6Kk5osp5aoNDRIKHzcKrtRLcXvF9VPY9BtHu/SiZ6fmNn13MJWxJznY4gEA9
	03zo8w/WM09/yC0np5O2mPtZ8FmC3wn9rqWywSut57UPtx0B4t9O9PNr4cw7jZ59/W3jwbABKlV
	g7J3uSGkVJw
X-Received: by 2002:a05:7301:4d07:b0:387:db0:ed7d with SMTP id 5a478bee46e88-3870db0f2b7mr10413937eec.15.1796279860109;
        Wed, 02 Dec 2026 22:37:40 -0800 (PST)
X-Received: by 2002:a05:7301:4d07:b0:387:db0:ed7d with SMTP id 5a478bee46e88-3870db0f2b7mr10413921eec.15.1796279859611;
        Wed, 02 Dec 2026 22:37:39 -0800 (PST)
Received: from hu-kathirav-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386aa203267sm85547502eec.0.2026.12.02.22.37.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 22:37:39 -0800 (PST)
From: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 12:07:20 +0530
Subject: [PATCH 3/4] arm64: dts: qcom: ipq5210: add reset to SDHC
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
Message-Id: <20261203-ipq_sdhc_reset-v1-3-eaf221188ac8@oss.qualcomm.com>
References: <20261203-ipq_sdhc_reset-v1-0-eaf221188ac8@oss.qualcomm.com>
In-Reply-To: <20261203-ipq_sdhc_reset-v1-0-eaf221188ac8@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAyNiBTYWx0ZWRfX1XZ8mlzSdiHt
 i55X+pPy5wlvkMjhGbCNQf1mvI7XG4iNdakm/43LRc9M0LEiZ8DvvEvUuN5TyJVdQljHZdfOtEE
 j1NiKMszjqZlY2P4Mks+lr+kh4lwqtY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAyNiBTYWx0ZWRfXzP4s4e87Jznn
 CN1qc092P9d3bA55ifpdWlyT/785wh5KCRONZsw47O3y6QdiPV6MoJwVvTQsuiC0qOTRkig0paE
 8KaESIguB6Fx1Tyu/6Py8gGKOWMJD/dfDXqz13sQzEodX0fmQuvO+w9xCxokGY/kAEziuKj9cpK
 kNUOovPoXepmkQ6G8S4x3FHfKhbw/YC+h8cnCzL5bD5123EhwmSXVaw4MGtseI53XqbmfkJRA9w
 ZzFgqGzojpu7l31RVLjA+U3L3y5N1qObQT5YPjRQjhBc3Cjb24pkT7PZ5ZYDkCf/+71D6WiNXhn
 CYCk95URfkRDhlXvUIgnf3iE2U2PoyXEBsoyemzh0XMDh6s0Ng/Pkkwtnh0xyRu3ltYIRot8hy+
 web9l3JvMhkBdPrMJseTAZlCeOoBnvMKmuXfaiYEaJ+VIGTxEazeyZnmknnU/W2yP8pex04fmi4
 ZFRfAG/bxbt3xMxA3Gg==
X-Proofpoint-ORIG-GUID: JW9-aQRI-OAmmOs2b4KcF8TSssQ6d754
X-Proofpoint-GUID: JW9-aQRI-OAmmOs2b4KcF8TSssQ6d754
X-Authority-Analysis: v=2.4 cv=fYY4WEQF c=1 sm=1 tr=0 ts=6b110e35 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=v-amYK1IqqXJikkxqtMA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_01,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 bulkscore=0 malwarescore=0 lowpriorityscore=0
 priorityscore=1501 suspectscore=0 spamscore=0 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030026

Add the reset to the SDHCI controller node, so the controller can be
reset to avoid timeout issues caused by the configuration left behind
by the bootloader.

Signed-off-by: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/ipq5210.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/qcom/ipq5210.dtsi b/arch/arm64/boot/dts/qcom/ipq5210.dtsi
index 0c1ede0f73b2..ca0d12c8fd81 100644
--- a/arch/arm64/boot/dts/qcom/ipq5210.dtsi
+++ b/arch/arm64/boot/dts/qcom/ipq5210.dtsi
@@ -224,6 +224,7 @@ sdhc: mmc@7804000 {
 			clock-names = "iface",
 				      "core",
 				      "xo";
+			resets = <&gcc GCC_SDCC_BCR>;
 			non-removable;
 
 			status = "disabled";

-- 
2.34.1

