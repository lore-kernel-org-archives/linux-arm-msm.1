Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797279356;
	b=Rr7DbGXP5qpAitkU1AhHYy3ttHNrD6FilVrthfHJideVsPE5cAh7sMgqEteSvbm2ZPWq
	 rOg/iNsZfLQVsNgoZHWOdSdZbkBexlKz0kh1IAHQDB8GfT5OMfoXH48MJioIIOqKTV15+
	 z2y4RgA2+eoGR4b5Nw+XKYtUm9lLwhA74OpcfJqjramAC+xPzxBJQV+UcwEmY2BSqtp3j
	 AuxL2ejY233xrTLHkDJiCFlYPo5MnWMxSK/w6rAeG8fNmZBqvTMMts69i03MWlOhcygpE
	 TAnAdkEsWsj7iv1n2IWGlWWs3WpURCn/dZOg3t76hf223SLj8RHVobHB2hOWi76u4sA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797279356;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=3n+zyAqylSAf2/snS62050sywRs10iSBJNQk8oLHRg0=;
	b=SpK4Ofxalrxly6txbKjASwmJq5aD/aTmsrX2bFp5f5puwiwfzfAWb87Akw1qtZDv+HYK
	 NO0k9+Od70s/lTrWNtPpqAsUrDNY4ALKJRoV+wueSzrvpLDGkq0fWX2imKIdCUXxu4CNm
	 A9aIA45PY6TJWIErUvj/aRYx+P0UY3gCbIETcdcMyyirgfZ5kJoYyBc7peM3uTkjjHwrd
	 6+cvJB43RxLqb8nhgeGrCnnM9kij5HtJOK48Xysl3YkX20d4d4jVfSHUgdPFz3r/GmJDd
	 pCCB8X9wpK5OvYmnlCRfjUgoulEKQhvvFI5rWqNuFALlRmh9BYOXB1Uns0RedAYZ1fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FDflk0VM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cTYEWEZt;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4702606A321
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 20:15:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4702606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FDflk0VM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cTYEWEZt
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEK9dvA3172519
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 20:15:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=3n+zyAqylSAf2/snS62050sywRs10iSBJNQ
	k8oLHRg0=; b=FDflk0VMWTRTHO/4BJ04V8DtIiJt/CvTpEzupy1p39gwSWswDCw
	C2JJgmvryNyZ1ZlnzgZOAxizS6FTyKcA+neaCKE1dXR7nn80qYki+p+r2NotxsSR
	UCemqNoY5EQU3jpU8bdufw36JwYlQAoA5ZDVwDTURNx6x56Ux5YaAQ7w9XCbkNA5
	muThLzDp/MZPyKLZq1nN8G/k3XXCnOtLpcCUEpl8BbbbR0glZEeUbrQOwq7DuCjN
	FqbdpdCOSLnWraaw3qC3efdQa8UF60MOXtxI/iJXPdtuP5LcovahIgXjL0xhNvlF
	0KCzkx8Mtj5xkNcsgMVOM/ATDXVAmIfwwDw==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjdnuaptb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 20:15:54 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b890462b83so4012996a91.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 12:15:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797279354; x=1797884154; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3n+zyAqylSAf2/snS62050sywRs10iSBJNQk8oLHRg0=;
        b=cTYEWEZtR75XXF4FG8wpEEQs/XwGKDaBHFQh4PjxK5s3cxpxfeGSJ3xqaq63G9brp8
         qQYBfDzyPk3pEJI9SgeARGDXlxpVbhJftEkD4zrMEiBVoG1DvGhqsoC8aytN58t9323d
         lhqZFicYvd3DlpFiRk7Tx7TpK3c070U+aIxtKHRCnESUfpLiS7CZi70oE8w9Z3pEoLyR
         g1yFmWXEuvLl+wbILQXMOgeTeeB0Z6PFm3KfUrOlN2Q0sm2nthHa5hSpgfgDQ8/txzUi
         ut8hJnOgkzEqnVU4kXoWUTkPja14CpC9hM6ABQ2hZQh7khYn7yJCSSP4AgUBmJWr0rMG
         IHHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797279354; x=1797884154;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3n+zyAqylSAf2/snS62050sywRs10iSBJNQk8oLHRg0=;
        b=WAMjdW1KUBw+LFaX295wk51c2mA/yfyXHWdxZLwcKH3WFXi99evsUGXuk0KyOJX+XD
         oClExIfrNuaUBm4FrySMgibcMdaGKNV49frESyG9nR+vakqHBmfZTgMkWC56U3whLXCl
         gOu/D4tFMojxuKw/6flkFQo39nX/OGGOlJT+/bK+VtejKmRQmbNqInr2yuhGgzH9FvOu
         ILajzAR7EyCb/d7L9FQKTttAwkd4FA6A0OduCjaRyYtw6bA3AyzmuwyUXzGOojjaFSt+
         TBZBJYSZZro5CHpi0Yay9vAlhch22LTplTxj7uWwukSk4pCn2yGXL9jWf2wpAFbgeNzy
         ip0Q==
X-Forwarded-Encrypted: i=1; AL+hErFxprSAY2dSHA547a4qLjEkfOo779kZyy9389D0pDepM9VmN89HwO5i4RIkPq2PvOhr/QZGKvsepU9bSqlh@vger.kernel.org
X-Gm-Message-State: AB4q+uGxoOL8quXv6OFkIXG2BmefoZyzDmMSiyL3Okvlh2kEe0piqhos
	UBhxpW4SeOdYH/S5S6hHwB4Zztb5O1cmLiixaFi9flk6CuFVw6IBx8IlIt0GjcW7HoVZjhr28EL
	5z+ZVoDKf5zX1C06rqSdnGS0FEyW2n8VoKHRNRT9aihMqTs1E/RG+AogsnA7tLZBkbuqc
X-Gm-Gg: AZFdTZeYCMQSpBdXHpvXlL0aQtaaM/m0o9BUptFSGwoL1auwZZFrS/HIKg6dQfL+6rf
	C8HiwoQieRfuWt7d999vDNRcG2ZuNINRqYZtMcjzF9v751YFPRMYZHtr/VOzu144ZRDXiJfC9HA
	V2zE/ev70u3QBBL++Z5kzqMJkeSnSjweqU9lV/1BT9KUqE7aLHekz9ydzwwR4IT5d5AQKj//WCK
	PBMUpLQ1ImYpmtVRGDlcwQV1T1+pkK8IpANqZOlAFjxhC8IDCnbnO4GGaYoTZT7zFv1o657hgj9
	IGRWO6j9K9gI9dag4VRqAFzXF+9I+/HzfkXx+0FEJmWcnd9/1kgMnPJWwfM+YFfPtnNIVzt/Nlm
	wYGmlenKYqBQANEzXEkc2PKWUMWfPqh33E6Tw+WKC8NdIZvQ6sUPBBtZHE8JGYpOu01QFOJL5Up
	TR5u/Ua/8lvw1N5L9kbfO5/VAFhyJKBcdQDnlnnnZFW90YA17haPLKgr0L7jQS
X-Received: by 2002:a17:90b:5583:b0:3a4:f8da:2478 with SMTP id 98e67ed59e1d1-3b8ea002959mr5650574a91.29.1797279353801;
        Mon, 14 Dec 2026 12:15:53 -0800 (PST)
X-Received: by 2002:a17:90b:5583:b0:3a4:f8da:2478 with SMTP id 98e67ed59e1d1-3b8ea002959mr5650541a91.29.1797279353257;
        Mon, 14 Dec 2026 12:15:53 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net. [67.168.198.145])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b5ed3f1sm1484627a91.9.2026.12.14.12.15.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 12:15:52 -0800 (PST)
From: Rob Clark <robin.clark@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org
Cc: freedreno@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
        David Airlie <airlied@gmail.com>,
        linaro-mm-sig@lists.linaro.org (moderated list:DMA BUFFER SHARING FRAMEWORK),
        linux-kernel@vger.kernel.org (open list),
        linux-media@vger.kernel.org (open list:DMA BUFFER SHARING FRAMEWORK),
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Philipp Stanner <phasta@kernel.org>, Simona Vetter <simona@ffwll.ch>,
        Sumit Semwal <sumit.semwal@linaro.org>,
        Thomas Zimmermann <tzimmermann@suse.de>
Subject: [PATCH v4 0/7] drm/gem: Add some cleanup
Date: Mon, 14 Dec 2026 12:15:35 -0800
Message-ID: <20261214201546.1569466-1-robin.clark@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA4MCBTYWx0ZWRfX1Q5VxqeMLeZe
 JdwKt5CuZV3W+hlO0p56vEYBMqBSZG3cOh39Q0gspQbUOJP/okxeAsSwTeOZvy3yK7Aop+inc39
 Q/TZKDcy2jR7JgjotkEo3gxDEDR6My+3uWNYv1b5IIk08iKU3lno47E+AxpkJ+5/uXssAVfxBbP
 ab7Kg45dcjMIjSk5VkdyimqAniUjqoILzIHRnk7sZ5sit0qYzQ0ovYkdkr2+mgwwos43fn3BbeR
 Kjy9ACUyZzzpv5thsl51a3pc9ZOMaU8NVPA40x4FdarjDlzMTR+F3FpMn41x21Ps6wcKv+umRvx
 VNweD5rY0vuDybr57tsXxgSIRsPOS+5Ebo5CuDjsCUv7Kn10Ch+lRGSv741YsKNLP3SzWNXUTci
 teVA1xtIjavGOykB2TZNI1IH1Ks7lIcqMt+47wj/o4w9iJSCwCdJ0gP4Sht6Uw61d+eRf8TRRJd
 4Jtq05b2ex8LZCGlGnA==
X-Authority-Analysis: v=2.4 cv=KqzYSmWN c=1 sm=1 tr=0 ts=6b204e7a cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=pmFJFYhysnllom5_MlAA:9
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-ORIG-GUID: 7YBYivVObEj05ODC6DdsphMawiMBf55l
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA4MCBTYWx0ZWRfX+AYcVzhm91RR
 BVFDkgD/3ctRE2wSU6kjib6Nj3gtqGqrfuSpworFr1/WU8jeoCYKqmKntj6g/i0kRnT7zCU+1q4
 nVqlxHjgnAh6hxusx9SM0KvhlbnPLoc=
X-Proofpoint-GUID: 7YBYivVObEj05ODC6DdsphMawiMBf55l
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 phishscore=0 impostorscore=0 priorityscore=1501
 bulkscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140080

I've converted some parts of core GEM related bits to use the cleanup
helpers.  I also added __free(dma_buf) which was useful in some of
the prime code.

Rob Clark (7):
  drm/gem: Add some cleanup
  dma-buf: Add some cleanup
  drm/gem: Use cleanup helpers
  drm/client: Use cleanup helpers
  drm/prime: drm_gem_prime_mmap() cleanup
  drm/prime: drm_gem_prime_handle_to_dmabuf() cleanup
  drm/prime: drm_gem_prime_fd_to_handle() cleanup

 drivers/gpu/drm/drm_client.c |  31 +++----
 drivers/gpu/drm/drm_gem.c    | 122 +++++++++----------------
 drivers/gpu/drm/drm_prime.c  | 168 ++++++++++++++---------------------
 include/drm/drm_gem.h        |   3 +
 include/linux/dma-buf.h      |   2 +
 5 files changed, 124 insertions(+), 202 deletions(-)

-- 
2.56.1

