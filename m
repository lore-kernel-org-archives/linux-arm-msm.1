Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796214635;
	b=EPl3AgOmKGFN5IBLoexNUUstqVczKrCgjdux9++8x8NbnL680X0eE6cAX75wBHrW+NmH
	 X2ULgQNvxFwshFIxyx4wEqLQbWci9/++WVWRxsUOIYRy0ntoNMM7pfFe4el6AgW/IjwKs
	 z12ZlRl0KKGQqS/REL3PP/9MDMhbe+4TjRCKkLzFQhdePQ3rYPh8P0pN9W4XQ9SZhKXTv
	 YLnXp40JJCOT/a1TPjB240aMFDRmlFvAKHHeb8WOf5OFWVfG5nOzqbGyOoKV1EoaclTQb
	 oJ0W8oHZddOWEk1U40rUDIK98YFo7YlWdTcimP1eoyWnrgityPawyNWc7LE/z71mdfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796214635;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=uJfVmVUtqs1yTzmqGkS3Me0uW5h6bjAzKdfVauLebpg=;
	b=unuz0Kr2MWlPk9Obp+6pSBUr9oYvj77LfNGXkwvOm0hLqvxe/CBhgrkJndH5nWnvdoMt
	 XKkWHyxaBbugVvrJhdhyQZZpWgx47+Lk3Ne0dnSKm5K77ZEmdKQ0TqCFhgxpFffmce/PC
	 OjmvpyZYe8yF258DfT6LqCdB9HwTC+kj3GTbp5c3Bm0K9o3tCIK980oYcaEBHIezYouTZ
	 dvqx5Vv5BjbSraV7zGebEDnkk07XEtso9ne4t535jXLKbAiy3UUE4/wa0T3fajLRgUvCZ
	 +0QTclFWGTZeGyExb59yo+BcOJ/cvhS/RN/b1myeGY0d8aLq58UruQedJC9pcneszhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UL18Xe4M;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="IvQpc/Bz";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC217606A329
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 12:30:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC217606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UL18Xe4M;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IvQpc/Bz
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2CAdGj361265
	for <linux-arm-msm@vger.kernel.org>; Wed, 2 Dec 2026 12:30:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=uJfVmVUtqs1yTzmqGkS3Me0uW5h6bjAzKdf
	VauLebpg=; b=UL18Xe4MfXayiHmMnEvPRplZ+dzVyO6QAhFT55ApKNlX2gJ/7rr
	4NJKkTlQXpMQoLmIFPUdHpvgK46mPWMZj+FeixV2Q3gVy1t1+tGEyPuc9oAujPaB
	ODXPJG5nDwlLYE9OlodH5js18fWmpk6Db2yl7RWv6XYav7ea+dDvMxLyzhzscxQY
	YRwvqL+d4A1iajH6aD2AKCA+fkhDU2WR2K47A2O43gatOH1qVqbHXt7RCIbvBXYU
	QH2/PILfbVR+PNDIpfGKIX+YRSJggRPmVYGqy+z2RSbZ2YtrD4Eks8cSZaG7LF/r
	C6+BVrlj7PTILr0L8XfpaaR3Pg8Qm0lCyWg==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jak3y02f9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 12:30:33 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b55745994eso3419878a91.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 04:30:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796214632; x=1796819432; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uJfVmVUtqs1yTzmqGkS3Me0uW5h6bjAzKdfVauLebpg=;
        b=IvQpc/BzFgwuteWp8VKEbz+yk7ZsSk+qp8d9muXWUrH431x67QbM3HKuFTvDeOUMox
         fEUycHnvJSWAhJBoa3PIwpTnbFs5g3Qwjia+FXsoVwJTh7twFrWmtMzl2/t9MFSdFYqP
         cTi2t6f8/NHac/4PG4CWnTT1UkcDDcC5Keh57dVc/2ve1qtJGFhX1x1X1qyPtw+djGni
         fLAgYXneyg/FtXDEhtQe/NIoI4nEsslINPmHWdA1++z4NVpBH0V5QVC+oM7O6ca9ZvTI
         UuvD1ncKBsJn9aPYkaS8JE8AfefghMuS7yRZUp+lSe86326FW7FKA62nNtBttO1m6Dcm
         zT7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796214632; x=1796819432;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uJfVmVUtqs1yTzmqGkS3Me0uW5h6bjAzKdfVauLebpg=;
        b=YvNFKhQfAkK1uTq+T1L4VHnBSTkr/wutuD3sEY/4glKXlxkC6AdR+45S8t/YIY6pXM
         MrVOIdV340FSAvo8kBIdzRGvUdsSBagRfOtaUnZApARAdOxolwXNyLWGhQBoT0BDTDXl
         i6WxZFOvdPVYiMkXuDNy6ZzY0SAHBDGgFNbN5pNUiGf2ZvFaD1UoXzQ4mpFGLzr0yRJu
         4/05NjBRtRKi1ihUagH/dQ7Z2TTQHu4/kCMUCu55qbnDeg20Kywa/ry2I7Gj/0suy/7h
         RIVMi4S4VPAacWdrjJv9ibzXknSK0W/UZ313A0PXJVShI1lBu1m1Qw7Peb9FIys5z6Db
         uFCQ==
X-Gm-Message-State: APuU4Z9IQUYaoJpPExL+F3Y2r9hVS6XeVOZIzw2N9WC/q5iVqy7wb43q
	9RFJSuF0uFCB9Sf2vZgGmjvltPni/Usg1xBK6KxbOEMdyA6APec2ZFcfqSB83nkbbsZIgXw0jEd
	p5JC0d92LCRDMWqH+VkhRzeuMgAAVUu8kdjW35buou0bFwicY/JzKh0tTPvTE92NS49Qq
X-Gm-Gg: AZFdTZdV4DLHwj3If3LBakuTYgGRZdRu6GCbgTn8FhELLcFCJrlw4NCYGreN+DMsP6y
	0zhzetPWrKPAvrBUOo1GgJbqRllDjv72fbiu1Qf3dFdJUrOTv9aSuQyNW9kMbmpecq84GhReUTz
	ppdZDipX15aSwbZEJBTqRddyTB5GIWilBRJkmJogTUrkDYQ8XdMQ+Ka9RfSy8Wt5KDDlSckx+O7
	i9AkDE1AoiSNuvvtbmi2DAHBPR05Kt5Zu4jEDPf1GgT2m9fydLNeRbG+iWmjmoPxOmEpVaCympL
	Z/xnZgCRVUlEGp9jAZ6ln31GmEFhJ+pivwtH04THww/W4qyMngYAYtTwPF4wS0DRbmvUOL5OR0I
	ySC7tYe+q7rvZwhRlF4gc7m9OmNAZEPsNPndjURVlsjnrWLcbYQd6E03bkamCnXQhm7EA9HQDbR
	ubKZUkL4BXGVWl2fpz7nSfJsQNlHCQLIdMVAArKIcYVbr0qiSN/c+dG6o=
X-Received: by 2002:a17:90b:5350:b0:3b3:b414:9aaf with SMTP id 98e67ed59e1d1-3b41c93b4admr26235008a91.27.1796214632179;
        Wed, 02 Dec 2026 04:30:32 -0800 (PST)
X-Received: by 2002:a17:90b:5350:b0:3b3:b414:9aaf with SMTP id 98e67ed59e1d1-3b41c93b4admr26234986a91.27.1796214631541;
        Wed, 02 Dec 2026 04:30:31 -0800 (PST)
Received: from hu-ymg-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405ecb486sm65451176a91.16.2026.12.02.04.30.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 04:30:31 -0800 (PST)
From: Yadu M G <yadu.mg@oss.qualcomm.com>
To: Herbert Xu <herbert@gondor.apana.org.au>,
        "David S. Miller" <davem@davemloft.net>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Vinod Koul <vkoul@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-crypto@vger.kernel.org,
        devicetree@vger.kernel.org
Subject: [PATCH v2] dt-bindings: crypto: qcom,prng: Document Seca TRNG
Date: Wed,  2 Dec 2026 18:00:26 +0530
Message-ID: <07d2545b5bb6bc292ea394e1683ab3c5b757fe94.1796214626.git.yadu.mg@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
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
X-Proofpoint-ORIG-GUID: 4g8t2kC1VzRQxhYm9csUF--KXhAK5hB5
X-Authority-Analysis: v=2.4 cv=NPdAaE6g c=1 sm=1 tr=0 ts=6b100f69 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=lHObh2IfMKzVuqTG74EA:9 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0OSBTYWx0ZWRfX1TIucPnub/1N
 7UclQzgFWa6B1ziBNaIK2AOpWKAmc0EuHDV5zgWszGq0ENx0/cHMS67pm3Ki9kq5GO6NvJrJya6
 FfXVjsJm8BtMndJTdoQ/UT+OpEJgMRVd2UABXy4sSC5yz252i9r+zQD+lsOJw8Qzc0BxIUWFp8s
 vqQUCSOjjZNT+2JJ4o3tD/yWc5SFhcB6jVpE6rAqDwdAaEgHokPMqkwLlsCm0vkMsuNSqOiD0bV
 Zr7MyWdxbu8JcVggMr9xDEmZeiw83Xzz6e7BZd35JjCv7f3Mh/lCBdlGu6YpD97HOoTNqlaCAY2
 U9mrI5Z5i1pY/DjKxvqIjGch+6NCMurnDtAlsr+AHGrdz3m5xlyrYthiLPcXD7UEfspsTe7RIFP
 lJH44EEqF2JGiVooWdSfYpZpWHknl3wzpUPOtOpnDrrpuoYmQv9fEYqO6iKOm2NRjSJIoK3BAbg
 ZUR8AUSjsol/wyEInvQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0OSBTYWx0ZWRfXx7icbXpxOyhv
 nf6tqeJFr91l+mOfGbRukHz9w58f+uHlUCefXPjd08n1loijRhbkCIysn+8yQ68dv16gFqX9+Vo
 ZI+PNoJy5T7jEyBZyRiHTB1ghEQYzCs=
X-Proofpoint-GUID: 4g8t2kC1VzRQxhYm9csUF--KXhAK5hB5
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 clxscore=1015 malwarescore=0 spamscore=0 bulkscore=0 phishscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020049

Add qcom,seca-trng compatible string for the True Random Number
Generator on the Qualcomm Seca SoC.

Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
---
Seca is a Qualcomm automotive SoC.

The Seca SoC device tree using this compatible will be posted
separately, once the bindings are in place.

Changes in v2:
- No changes, resent with the regrouped postings

v1: https://lore.kernel.org/r/b13bc8fa6aac6e9164ce9ad0ab202d0df491331f.1795517666.git.yadu.mg@oss.qualcomm.com

This series was prepared with help from an AI coding assistant
(Claude). It assisted with review on the device tree, bindings and
driver (formatting and alignment fixes), rewording commit messages,
and running the validation steps (checkpatch, dt_binding_check,
dtbs_check and W=1 builds). All changes were reviewed and tested on the
Seca Ride board.
---
 Documentation/devicetree/bindings/crypto/qcom,prng.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/crypto/qcom,prng.yaml b/Documentation/devicetree/bindings/crypto/qcom,prng.yaml
index de323969fe64..cec847c52f8e 100644
--- a/Documentation/devicetree/bindings/crypto/qcom,prng.yaml
+++ b/Documentation/devicetree/bindings/crypto/qcom,prng.yaml
@@ -31,6 +31,7 @@ properties:
               - qcom,sa8255p-trng
               - qcom,sa8775p-trng
               - qcom,sc7280-trng
+              - qcom,seca-trng
               - qcom,shikra-trng
               - qcom,sm8450-trng
               - qcom,sm8550-trng

base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
-- 
2.43.0

