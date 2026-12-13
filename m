Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797148522;
	b=CAbhoq8F7QIp6BO5KxMI3C5r91ce4oEB6hkB3U0ANd2TeotrRB5Chaq0DLaGTfMCS4uQ
	 MIqNNGxr3NsLkHCH4wAc0S/DOnEIg+SxmqsLyeyWHqe0lT5nkv/Mq3SQv4MF9Lyi/udF0
	 PPWbiO21kb93uhPQkB4JzlPkoaFNN+afrbJiE+VA0FSA7jf+0ATejD2YIwXSFm5hOhafv
	 SHDtbrY5B8aAaEr2KGMWgnE7kITTrJhb3/MjCdbFvAu4olq237oHoCsqZ+AHs4bHJR8Hi
	 i3fvE3R8cD7HFHuJCF/Ny7Yz4egsmN7H3r93/R5N5HaPWquMKsMj97CdEW3m71TgxsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797148522;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5R1Es1ftpwYhQLsEtOmA1v1fEnIle+KGNBtn8GJPTqg=;
	b=Hbyd0attKp2jteYMKcN5+ZXjqX8t+6aOA+PxT14WRdVoiGNfx7nEzM1gmKzCkbe8y3kP
	 7zg/y02vc50LrE8jmvb3kCBbJ6RQSiOE7cLvDq8rZJlCFO+IekyjHhgjvkQgqtR0xWjCu
	 ovpEsLeDsRvbtNWUbdfL44h6j3y06v44AdvTk61u/fZmipKrdcFQsxkRrnZetT3060DDy
	 HGhB7u5ZuPpM83RCx/2j7bdmEC8E+NF9CaJI6n0Bjgnk9grEYzbVwMRLYNlyLyPXZpiV2
	 gSS0jJp9D9XfHhh8vaJvoGsBkAtKVnCDnMEauv3RhmpAwqKZ6VG9SUJFXv4jw42vPGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=W2VjBjFT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AuWNovdi;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0737606A334
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 07:55:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0737606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=W2VjBjFT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AuWNovdi
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIaSDm2222212
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 07:55:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=5R1Es1ftpwY
	hQLsEtOmA1v1fEnIle+KGNBtn8GJPTqg=; b=W2VjBjFToXEQeb0Tnx+ArzwTqLM
	SaskOIIhVOorOg535UNLQStGkvObnD7EJ9YTiLJ4l9mRl+FrYWRw6Gv1HzCkBIG+
	7oyrGlKhVuIBvxxF5UBPoYtSAonTayCRHFqxtr0ktCcVbPGfU/oHyrNESAXBAVBt
	eLYCqfi2BXV+bz7T6308HnLKc+ADPDZF4wo2NqyslFBiXN+u67jtkQjhyngIf+QR
	a14vfhfpYhMbpO6bCMm89Yidf8uRPPWfpmg9v15Mntyjb6aiAZIYmG6xybolwvnD
	Qr0/Y9nO8boYNwDJZ2qL2c1AV7wqN4YiOExv2UBnG+xC4Mu3fgsJZdk1/4Q==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfrj9bn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 07:55:20 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso3685163eec.1
        for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 23:55:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797148520; x=1797753320; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5R1Es1ftpwYhQLsEtOmA1v1fEnIle+KGNBtn8GJPTqg=;
        b=AuWNovdiHYPwGJ/aBVUtAG7lFMs+ahUgL6eT3platdNN/s1S3Ljhm9zG9dhmMGmZoL
         TIfrjLhtXJWD0XqY2dVH8Bt7Qsp2fsdaXehY2e6DTVFGiYP4HVxcayJIKkZo4x+/pdse
         zyrdtlt0BznkQ4geqJQ8URg23Zw0WCEfNX7Pg9G6+Y5HQFFLYQdKJPPM8ig9/us/EVlp
         Q4UZw830L0nYpHx7twD3DWAMQqXg3ImfiWKP6LuM2Rlquggttd5fVqiT37JnVUURF1Ff
         z/lhUK+Sr9JnWD8QuNDGts3UdfuGJveMrFA+dLBpYBjafQTaDLSCT1CCwQy10mXH11LD
         GC+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797148520; x=1797753320;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5R1Es1ftpwYhQLsEtOmA1v1fEnIle+KGNBtn8GJPTqg=;
        b=tS1jCK1yEa1iDQTGf466sIrlGHFfRuNU0TKADIlTcV22eVWSgijxpz8+KVRc3ULr3k
         LaK4yh22JkBrXWPs09T74P63sFnyHZiPPIn4XzHABT8jve79PJoFhCqTVk3m3P/8+fY8
         /xMvGT7y5Eql1zyu/LE1SJotLnPmP8D76UaUVbLpiTy0E0E1VS0Qbqwj0NzIfJrdzHhz
         l3CTYuQKs0lhvXPbbRv8FX7eDuJtjiHH/HJ55zBjdANWXX3Qbdkt4i0DRHQe1PYZwrOY
         UsyRes7xXXvlA+53Ta1AScutZBZiAqXh5rIlu5lzM44nblJ4t7cMAq2r18pc40BiTqpm
         0low==
X-Forwarded-Encrypted: i=1; AL+hErHEdi2WM4/AdPrh1LqEdtk5+WSC4WlpXUWWtlKKIz3lZu0RP3dsbMtppGe2pWnl5cUPrHhJhJW5EXIDFO1Y@vger.kernel.org
X-Gm-Message-State: AB4q+uEGT62gHyImR4FRG49gI8u0wQkkIb0uodwXi0NAlWP+8nOAfjs5
	UMEHMt2sgy1vN1f3VQfILADlfzJn5Kpl3IVYSAhkOAVUqEneOqj1c7CgwlNa72wYdSCaa5FpVtj
	hNjEPUl3dCJDcst+wTI5F4ZSIov9ps1qcU5nEz7PKhFan42huk+1cU7ULS3dRihR/n+By
X-Gm-Gg: AZFdTZcLqmsR5krVySf7a6hER4Jp6I7UqRM8lElhhnmJUD+lg8tMaav2OT92JVQl1vP
	F76bdJdqmUwylzsEkq+NrMWWBu9vr3g0pT5ahiafUfzU+xECJN2PQ0iabMVZmkDZ7HNIXSWLVC6
	lwH+MHQNRlos76oTfVaraRy7bJYcnOFYFvUMEOrxe79BZX0vTw4wJJ2MrFsl7HgOA5WvXZ6wsnd
	CUcpUpljn09eBRqyqdfUG/xdkhozc3VktoC43BXH8AT5kCh4LwmZhHS7bXxhhKefP5Xof035nDj
	N1Y8sXvjOanJnS2XZcFjHJjDCZ48dd4o1q7XbgOA5UrgQJylJchxtgO7N0w5Fu6JFoFn6mCWE6P
	DibLjbxX4KXkc0OY2gOYt7DJWj7QvjBzU0+ti5120F8+zK0ypPPxZciqTLOGtjy/7SfS4ZkC2g+
	gPA7pQhmrvtZ3PVtEy5MjFrBf5509HzCitHXgKGBurMIU=
X-Received: by 2002:a05:7300:cc12:b0:386:b745:ac60 with SMTP id 5a478bee46e88-389f63e01afmr4317965eec.18.1797148519784;
        Sat, 12 Dec 2026 23:55:19 -0800 (PST)
X-Received: by 2002:a05:7300:cc12:b0:386:b745:ac60 with SMTP id 5a478bee46e88-389f63e01afmr4317939eec.18.1797148519317;
        Sat, 12 Dec 2026 23:55:19 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76abdf4sm27465322eec.14.2026.12.12.23.55.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 23:55:19 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH 04/14] arm64: dts: qcom: hawi: Use hex for fastrpc compute-cb unit addresses
Date: Sun, 13 Dec 2026 15:54:31 +0800
Message-ID: <20261213075441.37369-5-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
References: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDAzMSBTYWx0ZWRfXyp7IaMv3+26A
 IABVOaCBzhGr2+MUaPefIkkn4+JY6Ot998pvrJ4pQSAeUVLWvP2BQKKWvs+hxVjyNVaT12sSpsd
 rtNS1FI+63MIgekrGBatnlDPMgnKlZ2zaRM9OPi5ElmF8oaqNVXKM4Mx6M8c4BW42sbx9Ds3b49
 cXRmQXwvgFs5t8x71wF68OsjKNu0mkfnCWX5C8n7fCjrleZ1rUXVvojk1ACGWsntZ9ywyRaVDUJ
 rm+cxcPg+tSjP+MNt7R+hTXMgbLFa43Z8arJba29UUYPCqfR5t5OizUdeo9Lu6qgi33dzNRR0hi
 Q0659t9iyzRAcRDsLZklNIHsIduUui0L1sF1eA+P9bzNOgUm7D94qr3rG1peaRbAXI3CcT7a6XS
 bSLc+WeNltTGSrKx+vhqr6rbMyv69DaYT+yhnVQ87hM2tJnkGrnGb45TGoGmzXY/Va+XfSP4X4u
 RnmkZo5/j3z26yFtASQ==
X-Authority-Analysis: v=2.4 cv=AMzCycPh c=1 sm=1 tr=0 ts=6b1e4f68 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=WOXUIq9ts81PG46Sq6UA:9 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-GUID: 8fuJRo0vtstoecMsxQTQ57drkvjMJz1j
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDAzMSBTYWx0ZWRfX+0RXlSwXihyN
 raQFzSn/ErZtyZRqeF7EknuSeaxPmajoUHFfdTzNMQbZKASunARM62wJRURMmtu+/usiNtcj8g5
 Hd9nQvQD6w399/eKwXMnccxLWVxiwnQ=
X-Proofpoint-ORIG-GUID: 8fuJRo0vtstoecMsxQTQ57drkvjMJz1j
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 priorityscore=1501 impostorscore=0 bulkscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 phishscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130031

Devicetree unit addresses are hexadecimal, but the fastrpc compute-cb
nodes for context banks 10 and above use decimal unit addresses, e.g.
compute-cb@12 with reg = <12>, which doesn't match the reg value.

Use hex unit addresses and reg values for these nodes. The values are
unchanged, so there is no functional change.

Fixes: 6045db811eb4 ("arm64: dts: qcom: Introduce Hawi SoC")
Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/hawi.dtsi | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/hawi.dtsi b/arch/arm64/boot/dts/qcom/hawi.dtsi
index 77d704fa6cf7..f0762ed70917 100644
--- a/arch/arm64/boot/dts/qcom/hawi.dtsi
+++ b/arch/arm64/boot/dts/qcom/hawi.dtsi
@@ -5552,9 +5552,9 @@ compute-cb@9 {
 						dma-coherent;
 					};
 
-					compute-cb@12 {
+					compute-cb@c {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <12>;
+						reg = <0xc>;
 
 						iommus = <&apps_smmu 0x080c 0x40>,
 							 <&apps_smmu 0x15cc 0x0>;
-- 
2.43.0

