Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796093709;
	b=I8jxcOa569vOoPIwiv/toajaQlcM4f69LBc4CNbK9lcr+nMLhGUsH7dI596ZHf3i9+K8
	 kfpaG2A5scWIZfJHQKyQ/4LDsSgiZQsxB037OlZJ4K5BBjDm7zs8ORXrrAVdv0s5z/cXc
	 W3BkBI9njwGdUTbPlgNmokiVM/e3wxi0sMQpiop3U7ZmDKFWnV44cSFIz8fOJjIO4mKgH
	 HEKocQbi/hyAiatuUCI99QYDP8h75O7LaEZMMeSiKvsL457pdPp/ecy6+wS9FdyRpaA4c
	 k6+gv3nM/1IAqPEclZVjIQvpgTKTPsgKTVz0LYwVRHueCGBU4cUHOYXxSHJX6nqYNcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796093709;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rnu04p8LGSvQLp4Z9auw8QJ1n11H6+DhWWUohZetQtg=;
	b=vbXqEOUqAqxIXLtqqWQx4TLAyGcVAUQD3X1A0jrExyhtUsYhb1zTYEeF0kgCE76ArLtd
	 25bq9Ql7QRr08afoa7qWsVJgzMo7JZJZSYW6VmiC+D+1mfDKQJAUomrQryUIQvumcMqjj
	 fsMoAIa8PLMYkH8oeRBXnWzgI3A9UG6fcirRhon4xavaPgUfkJT7SirN3wWgr7fVyaN2+
	 7AEhJ5RJ2FJDuaC2fKiNLzTKUW5x0C3X7VoL3Wrk7k7cb78wu7uVPQ0c7a6CEx46oYAV9
	 7QuzjaLhAdT/Sle9nmwt5Y90e9yAz85zoh9Ow0NSu7vELZ0QSP+CdPea88ObxlAFjRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Dcqs+0Oh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LIZerxq4;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2E4A606A325
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 02:55:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2E4A606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Dcqs+0Oh;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LIZerxq4
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B12L8bw1043700
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 02:55:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=rnu04p8LGSvQLp4Z9auw8Q
	J1n11H6+DhWWUohZetQtg=; b=Dcqs+0Oheal5AIf4vZH6FIRz3AWxHUt9hXpS/1
	tlCndHL5CLPYAWnqcJqleyn1kPxTNCEUSqR/vO+CH+TZmaynyHuX5Mov8ys1J8ZC
	1eTN9FGR1hYGc1kZAVWEB7DkGJIC7v1OZDNzp93SgoobT8SdfvGTei8q1sMtnAJT
	RcRQaaf0j/WM146mc2xCqwoombNgsvD8lmemjSSXHKdpN5U2UcdjAeg+JQsrojqA
	lDFhBdjX4kv0yMjipnYjqbEUvtcYdhJrnkuqKrNLQInfxxlBkeWIncHr73xXQmEL
	Aqh6tDi9cBTUURzbwG6kxHqJ149RGAHsp3oy4dKLX6TNFBJg==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9ke30fky-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 02:55:07 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cddf34086c8so6487827a12.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 18:55:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796093706; x=1796698506; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=rnu04p8LGSvQLp4Z9auw8QJ1n11H6+DhWWUohZetQtg=;
        b=LIZerxq4jychFp2uBWr8Nd3JNGw8DLvWFpVcBeZOAgXDQha+EZUWAla5I+VRD+f7xU
         Q9VQDPqwjjhNrSlT5ldss3XC3AQWLQYDIjrebi9ho4wFRkSvPKi19Dgag49yyEWbEF0Q
         ZYLO6jKIQ+zMVRDiii14KLCnyw2CoVkONTbjhYFlMRLwr1BYl2oamlh3Qsp2IYGLU6yH
         LmObdSLbfvaECZ+HqectSNf9pn9KpJq7bRRRsA/I0ZzWvAElDdsqYm8QLqQopal+oTaf
         MA3OFkCM+M+UjNIuMGO+Y7vKcmR0/lIYKkdxPVI5BT3ocUuG0UQBQQM9Aou8TVwQtEwA
         epVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796093706; x=1796698506;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=rnu04p8LGSvQLp4Z9auw8QJ1n11H6+DhWWUohZetQtg=;
        b=oB/45d4Z2FhImILHvTEELYzNFd+cSaLioWYIF+KONaLn9Sixtq3GsKSG8Cu2ge3pzA
         rXHDjtGu+VDaQsEeEPpWcBG8YdG+aaACPp9GO1LRaxirHhrcUIcwDGT/uWvpxiDDmd0J
         5RhOZZUO8RSovLHJysdhRuS2KMVCZRnh2/T2WJKmBJViJGdXURKOAaHHE2WYq5M1dAs7
         kPuCZZycA2XhZjFVDowG6VelzR0AgnOxV6cAXJliCs/Eip8cJIeKfbriJYhbyZOIj9LP
         dKBhCYOh9OKxNoqTiOzNAROsgDg8+GaSknIYWS/cd7W7wfi1IFzUeqcy46HvJqM/p/wa
         06bw==
X-Gm-Message-State: APuU4Z/jIOpe3bIJ7e3RnCq04sXRVSsLlQwx9MkYUPsHfAKlmlzCmXIX
	MCZ6ZPgIWsgHiZa91DXN89oD4eY0Dq0NhmUy7l7gWrlwSNRLuukXuct3EIWJ2oqzKFkoH7mOx29
	tQlMvDcguw0Z3yvgfKsaphdVmG9QRqGEZOxyvH7bcOQ5dhPMEUFhNpJ/djogBwGxhR8868EiOHN
	YlpEA=
X-Gm-Gg: AZFdTZdc11thDZPMvIwsc6DdwRfIs7DXqt5+NW4lBEmMzLs6gr1W/k60iXsGadese0w
	gVAtLu1ec7lQY4t3p1f/Grk93bdj0bysPHO04hPBrlm96+6Ec/S5i1mYKmV9MIedF88xbcQqw0M
	vAP8V0qgIS8BQWo84luho3beyVOWSh/6FAqtfuLVOdhz5JeGY3x2ELmOvMlQg9LpjRtac2aYtkb
	3PKh1mAI58WXVAYhTRUiTQZPutklwra92mge/Spa6AUVV1NWoAtxtIllWAZIQLRYMX/KPoR3T8F
	0edxV4tKnmhK5FcgLYJwxGhzZXlsKixFCWbeo+RJ94nwjdacmW/NHuy6lA+WkI3xRHSBsUtT9vj
	TVvOL+W/RS35sS7+n6UTqDTfEPdqAh6gKN8i1FCoXnmuxWwknAB9LovUxb3PrhiNvnDIMld7uOw
	wdUMtkRD5M/MSgCDgWpGXQl9PWXM4ZcdOrGYDj9f5rDM7KPvQ=
X-Received: by 2002:a17:90b:2e4b:b0:3b4:e3e:647 with SMTP id 98e67ed59e1d1-3b41c55f771mr36239841a91.0.1796093705678;
        Mon, 30 Nov 2026 18:55:05 -0800 (PST)
X-Received: by 2002:a17:90b:2e4b:b0:3b4:e3e:647 with SMTP id 98e67ed59e1d1-3b41c55f771mr36239818a91.0.1796093705216;
        Mon, 30 Nov 2026 18:55:05 -0800 (PST)
Received: from cse-cd04-lnx.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405d639fdsm58249565a91.10.2026.11.30.18.55.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 18:55:04 -0800 (PST)
From: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>
Subject: [PATCH 0/4] QCE data DMA transfer length fixes
Date: Tue, 01 Dec 2026 10:54:49 +0800
Message-Id: <20261201-codex-qce-dma-bounds-upstream-20261201-v1-0-c15d01b45bce@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAPo2DmsC/13PQW7DIBAF0KtYrIvKYBiTXCXKAoahZmE7AbuKF
 OXuJU7aRZdf+noz/y4ql8xVHLu7KPyda17mFuCjEzT6+Ytlji0LrTSCViBpiXyTV2IZJy/Dss2
 xyu1S18J+kn+1YCwerBoGQhINuxRO+bYfOp1bDr6yDMXPND75Xf38p+6dX/GNFL5u7cn1Jb0YW
 qYpr8dO2z45RFQEyTmdQrLWxGDZ+94EshEx0sBup/xKY9vWpqYQTWI02rpeMw7RWIADWB+xB6V
 BoyGGIM6Pxw9PvxDFLwEAAA==
X-Change-ID: 20261201-codex-qce-dma-bounds-upstream-20261201-b45695077c6c
To: Bartosz Golaszewski <brgl@kernel.org>,
        Herbert Xu <herbert@gondor.apana.org.au>,
        "David S. Miller" <davem@davemloft.net>
Cc: linux-arm-msm@vger.kernel.org, linux-crypto@vger.kernel.org,
        Wenjia Zhang <wenjz@qti.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796093702; l=1929;
 i=wenjia.zhang@oss.qualcomm.com; s=20250717; h=from:subject:message-id;
 bh=8hOJT+Is+UeC1lr8IBUriQHxe1ZedXExjp7RJWtEDyI=;
 b=VhQcl7tOXty7AXQM3lNqcgDpsmsUhI8exJccy+O3j8QnS3dMep6W5a/z+wpXBIkRTf9B0hD6F
 FyGXNAiukKoCZrcrc6oelmZdkUMDPkf9HQ/K0e+2Ya6WuFVu1H94l7r
X-Developer-Key: i=wenjia.zhang@oss.qualcomm.com; a=ed25519;
 pk=Of53/+6KgVgPh1R/xUMTbXVCnBiHTmHby8ySh2ShLtw=
X-Proofpoint-ORIG-GUID: _mq9z2VTR4WCdF09J4ZwT1pYaXaGSbAD
X-Proofpoint-GUID: _mq9z2VTR4WCdF09J4ZwT1pYaXaGSbAD
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAxMCBTYWx0ZWRfXxw68adqSVRnn
 pa9stvYUnFHWMcbg0JgjzxZlnwWDSEBd/FbsZg521+MEZTNdsaxSvzAXkYO41GvQaYBOVxstqmX
 8hvFV2mMwty+Jg+ekmKNV32+0ua96KRjCbL4NFLTWNq8AtYjuRrpkNyJh3SJlrxBaGjPVE5SUm3
 l8+yNo5AY8sjpVRPdwkKn7R4LK0lJSwan9eGNcV0JiYpElM2kPCfS0/0VELK5rnx0Z29WmF1IeL
 6fKo7o/KuzRi/cbncM/c7RTka5AyefgCoT4anA4t/9LBq/WZUVbghhIA1amt25TpTzcWYhLpsuz
 OaTBNdHsHs+WQkqHCWXyI4MUpnL+pyI6ck/M5bJdq+48QaWj67P9yraDboi+NygaHzp2ME9KMey
 txbmNgiKm31Hk9J0Fz9+zlOjUDYQTQ2GS6kOdsmi1oF2G21Z6XzVcoRFglkrTEwAX0uT7fj3d/T
 pZY5DMPTWHtMzWpON+w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAxMCBTYWx0ZWRfX+st/BFWE5POk
 MTVXZvupbAbBi46uur1qOeka+HZ7L3Ly73aDM65Me6npgBUjD6gSY4AGljaUjbqZX/ggzb/j2Cn
 ovkaiF9sUqBRNM9IIbgm4+D2ot0oWe0=
X-Authority-Analysis: v=2.4 cv=H8BOUOYi c=1 sm=1 tr=0 ts=6b0e370b cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=-WBxBfb9dI753Ow5tDAA:9 a=QEXdDO2ut3YA:10
 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 priorityscore=1501
 bulkscore=0 adultscore=0 impostorscore=0 clxscore=1015 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010010

The QCE driver can map bytes beyond the crypto segment when the last
source scatterlist entry extends past the request length. This series
bounds the input mappings for AEAD, ahash and skcipher requests and
checks the mapped byte counts before submitting data DMA.

CCM decryption also requests a burst-sized output tail where the engine
produces only authentication-tag-sized zero padding. Use the tag length
for that tail and validate the expected output byte count.

The series is based on linux-next next-20261130, commit
253f86660c1f882fbf554db5eaa34bc5d66dc7e8.

Validation:
- Strict checkpatch: all four patches passed.
- ARM64 W=1: all QCE algorithms and the core driver built after each
  patch as modules; the final series also built with them built-in.
- Public prerequisite lookup and direct patch replay passed.

Prerequisite: QCE core/auxiliary split v13
https://lore.kernel.org/all/20261127-qce-fix-self-tests-v13-1-80b601792901@oss.qualcomm.com/

Rebase and cover-letter preparation were assisted by Codex.

---
Wenjia Zhang (4):
      crypto: qce - Bound AEAD input DMA to the programmed segment
      crypto: qce - Size CCM decrypt output DMA for the tag length
      crypto: qce - Bound ahash input DMA to the current segment
      crypto: qce - Bound skcipher input DMA to cryptlen

 drivers/crypto/qce/aead.c     | 156 +++++++++++++++++++++++++++++++-----------
 drivers/crypto/qce/cipher.h   |   3 +-
 drivers/crypto/qce/sha.c      |  76 +++++++++++++++++---
 drivers/crypto/qce/sha.h      |   2 +
 drivers/crypto/qce/skcipher.c |  59 ++++++++++++++--
 5 files changed, 239 insertions(+), 57 deletions(-)
---
base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
change-id: 20261201-codex-qce-dma-bounds-upstream-20261201-b45695077c6c
prerequisite-patch-id: 1fbd4fe6425832e67d4511915ad631021264ce1b

Best regards,
-- 
Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>

