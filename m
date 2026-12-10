Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796868972;
	b=kr7UDP3xB7tYHfAMjldatIWYDa1yQcEBMK2B9UliPBOqbxpMEA6ftbU7PUxuIAmOyDHD
	 iCxdAdPKmdWUgN6Bety7SEcq1yc4fdesiktTxoO8mHvfhws7JyHg6VDjc+gsoez5XFO/I
	 SxlZtwBKU7N+A1Q1WGPoUmjjEGcVBOHvyhdFglnHcQkd385SI8gPZxSaaLiF4NxazScCo
	 HqswMcCWV0pb1Iz8aanbIFx08vbs7zrKnOO+UZ9Mv6E5ivSkyd3odCoTOHzdBXwuhPaG/
	 SxoIrKZVogV802J62iB3r9PNBjRv4epb42StOSTxPSRHtdJteV5xTks654SRwTdvPYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796868972;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=pI/wrlRqmggGKDiqqs1VttZ45TAkB0E+phxHu+HJg9o=;
	b=CrM51JPQQQVwLZGxf9+ymlsLH5WqeZqtGz6//Xj9rYHKIvifnINyNMNZ0595nf1yMeqE
	 6yz9ZLrI1bSXsRxKrPmERPn9XT+E9eqKrpquVdR8sQ40TlBA9ex0RD4oQDKx1aDwDdIxv
	 fuzIeCQlffPTc97Alu16fTkmZ79oYiCoEv+F691qaCkmeb19+c14AfJvK9x+BNEVPSYSy
	 csf3VmJfYPqsiGKAmC2hpXOtU6I98kiBb0YsjLoAh2K5T6f3/kxfDpcpZt70jyz8h7tGy
	 PV+Q0KOEtx9BgAsICvqP7tBwRa1fU5Msg6tH+a2c0OFjiR3L4XHhQc6/bRbmtNYqVPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Lo6JNLsR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KvDMmtgO;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C140606A31D
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 02:16:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C140606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Lo6JNLsR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KvDMmtgO
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9J57hJ1658565
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 02:16:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=pI/wrlRqmggGKDiqqs1VttZ45TAkB0E+phx
	Hu+HJg9o=; b=Lo6JNLsRIU3s2U4RhF4kW2vR1qFora8UveEJocJwHu4h29vhjiu
	PuNcvFSFXncfvCHr7/VMQFeDbNHIwhOH5ZIk0Lrll3+SLZJn+Jkp4NDlOZ2TG3Ok
	x3W2d81cjUcYre/dVeqHhf2dEF7UPl0vvG5Wzh+T3+E7AAAZscAK94Lohe9ETHBr
	GySstFwUytJV5y49cWkiIjHfzfHIzFSJBBUUOVfGWOCDd1o4EOmtcjKKhbIev9tm
	ch/V+wndYkGjTGjpj7E/nPT4YJ4g3MtrXFyXB9p5FAmUikmvGHpefJqj/P0n1LKm
	2mm9NVlXxpGHrPAqUjja+KU9906S49zXQSg==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8xvaruq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 02:16:11 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f053f95aadso17499415ad.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 18:16:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796868970; x=1797473770; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pI/wrlRqmggGKDiqqs1VttZ45TAkB0E+phxHu+HJg9o=;
        b=KvDMmtgOxQUH7QWDKlhHJ7Ts1SaIFDdCxithEo1huHYBQwoGWSI5/Epk+7KkUK7OCm
         /An20ZzENTlFXIkmqpuNdLkhshMlTEhZNFvEbjXIHdxF7ERafdabKfBNJcyTz9L0jGic
         xtfHsd+Z6irN2H0p5jcWJLgXWCsC1ztik3MyUbl445zWOcrqKnoILhbKIWNyxQL23mXj
         6vPSrI1UaCvDBDBEC5VkV3DN2qKwl8LZy8CjC+RvrAbaJMOfolF564FTQNCTV2sitaUQ
         GoohzQX5VxKRlO15kCGEPa9e+UlDjV3A16ElST0ON5peqfsEJxRLi4cIiw6rHsE7bFPX
         nyTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796868970; x=1797473770;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pI/wrlRqmggGKDiqqs1VttZ45TAkB0E+phxHu+HJg9o=;
        b=uCHx/85YqojGndDY08wySEQwrGGIN0V64qgGyNg82P1IL65HRu9me/iWJ2WeNnFL+2
         beBzqiq3fjxP/vAAGilrzwz1obb0falP2lj68dHT99wTkKo0l1X29r8SOoqz2hfskvE0
         ufMp03rb0sO5UkkhGnrVPG/lG9xdmKXh8ZoPvpXl1F/4kwQdlD6ZivE6nfFuhRW1SVG6
         8RFrlLpA32KQRR2X+Jz+c6mmTA38Eoin2szmOAw0pFrJLGXueg+2RB8gv6fDiMlIN8hQ
         OjPN/K3e0ezSVgNzKO0wGkCkDgi0IrTfOSJdFvaxou8IX2VIO+lnE8FRiZXnkQU1Ffcv
         kD8w==
X-Forwarded-Encrypted: i=1; AL+hErGRU/v9QjX+TDg2wVhLBMrHwM3V+7zAwo7+3t53oSvY5G8HOclA6zpZJSxIVz/Jp6wLApThlphBdsuuaH1k@vger.kernel.org
X-Gm-Message-State: AB4q+uFkr3J87umdHGEGmBAEpCbR6qkIOSJ+M2K+gE+ZTmvG/nT2wvhj
	a/2xLFhktoybivUAb2Tt1t1zLYitZJvY641WJ/9C/cft+qdnYSw/CBjhhX6NgEvlSYflwLUorqT
	00yAL5zlnJGkNGDq1R0IHf/XgC9pe9+e7nvs1aDaPJAKIpNShlG1XMaT7A3Sa+93783u8
X-Gm-Gg: AZFdTZdcQiYNDOshkkiTGafDjsx0V4F910tgDR3WAiSZQ3E7i8x4MG7CETdzIEfWP8P
	Ssw7rbBO2ALxvyuxUK3DdE78qxSDLwrKZk1PmTmuCTeWC6o/2CDZ7EH4hxLiAsXC7tkVg4E8zDd
	Ufek8sVQtbCBwyEkolDNLhhQWACepqw6oeFLi8dBcQ0oPoWrScH9e9B76aaUwMsy1FOYsjuI10R
	ppxo2FBoou3oJY0nMyW2Y7YKJrwowtEYFXAlV/+KiNhp7/IXUN8eXvS6Zwe+0kM2ZrTWmONyxJO
	/naWiGvNeY9sRPhF8qYuJ2idmHpTLv6NRgdDYo8uOArvhDHfcolTw96ckTMUx3R9M3HiyIzeycY
	SiM+TdpisEBzAQ5qRaMZOdJgq3Jlkl9m/Ry7Bhj53R8c6kpjg6nDqDUI+Lv0U3RNGEMyucD0Vak
	oHm2l57q5xMdVfMacTqX4APRhViG3U3yJroIcTjlxEt/CgZLGcRgx2ookQ/WaG
X-Received: by 2002:a17:903:8cc:b0:2f3:ca00:8b22 with SMTP id d9443c01a7336-2f42c5586a1mr41526895ad.65.1796868970171;
        Wed, 09 Dec 2026 18:16:10 -0800 (PST)
X-Received: by 2002:a17:903:8cc:b0:2f3:ca00:8b22 with SMTP id d9443c01a7336-2f42c5586a1mr41526715ad.65.1796868969713;
        Wed, 09 Dec 2026 18:16:09 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net. [67.168.198.145])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3e0a30sm27636365ad.53.2026.12.09.18.16.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 18:16:09 -0800 (PST)
From: Rob Clark <robin.clark@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org
Cc: freedreno@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
        =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
        Simona Vetter <simona@ffwll.ch>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>,
        linux-kernel@vger.kernel.org (open list)
Subject: [PATCH v2] drm/gem: Add some cleanup
Date: Wed,  9 Dec 2026 18:16:04 -0800
Message-ID: <20261210021604.1586988-1-robin.clark@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAwOCBTYWx0ZWRfXyDuy4JTMAZTW
 R+pRbRUwEaqPSefoSZSQEhzMpV5VebtTZ84ApJMf1fCnsXG+iYL8mitgtE5Ouyc3e5Qye1uShL/
 wDOn0dZNpJAqExW89w9IaxhTn7gG+4Y=
X-Proofpoint-ORIG-GUID: sP41J2QpNTechAYY3ZCnNdfq0aXDhJdL
X-Authority-Analysis: v=2.4 cv=Is6L47/g c=1 sm=1 tr=0 ts=6b1a0b6b cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=K3_YPpXzQf2qwYZgzNcA:9 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-GUID: sP41J2QpNTechAYY3ZCnNdfq0aXDhJdL
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAwOCBTYWx0ZWRfX0UbVik1XN9A/
 oru5FynFPMCflVS7LlT7X8zzrQMhUeLtP9xSjquduQj1JAOQ5QDu+7z0bgyRrT36/qHfLtWgbgK
 7ycpTSj/WHT4OQUgwXiwuMHw6Gi9dL2KTOUSowKlZv/38BV5ssFGKhW924if8fqjO5hEM5xStP6
 2gwN4RBabZ3I5LhkcxR59HKott+4b7LLYoGU4jaRSYTvRDvdBy6Gf8M4fx1SpXNdJCTIGoiKweR
 7ZcHP4bXoU6/ZVqrAiVnAGajRKpivjGHaeobX7Wu+X2QrZ+32Gn6I5pwO2gsr9iivJe161JtUVA
 GkuMu3e972f8NbUYYufXE/O5a1ATN/ZKuvFMJgaiRp+itZV5JrtCQLpKNPsQc7DuV/6Jtq9iE17
 3xnxDyiQq/3qcMyi2t3xmIASapEndO25ZSoNd+dnrvGxNGsRcyZZmdNze3imj8JB8Dq/hoHl1Jy
 jByRwCbdYJp6zVhvOjg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 malwarescore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 spamscore=0 suspectscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100008

This lets you do things like:

	struct drm_gem_object *obj __free(gem_put) =
		drm_gem_object_lookup(file, handle);

or:

	guard(gem_ref)(obj);

And get automagic drm_gem_object_put()s, to simplify error unwinding,
and such.

Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
---
 include/drm/drm_gem.h | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/include/drm/drm_gem.h b/include/drm/drm_gem.h
index ed329408acbe..f10a39c1b32b 100644
--- a/include/drm/drm_gem.h
+++ b/include/drm/drm_gem.h
@@ -34,6 +34,7 @@
  * OTHER DEALINGS IN THE SOFTWARE.
  */
 
+#include <linux/cleanup.h>
 #include <linux/kref.h>
 #include <linux/dma-buf.h>
 #include <linux/dma-resv.h>
@@ -586,6 +587,9 @@ drm_gem_object_put(struct drm_gem_object *obj)
 		__drm_gem_object_put(obj);
 }
 
+DEFINE_FREE(gem_put, struct drm_gem_object *, if (!IS_ERR_OR_NULL(_T)) drm_gem_object_put(_T))
+DEFINE_LOCK_GUARD_1(gem_ref, struct drm_gem_object, drm_gem_object_get(_T->lock), drm_gem_object_put(_T->lock))
+
 int drm_gem_handle_create(struct drm_file *file_priv,
 			  struct drm_gem_object *obj,
 			  u32 *handlep);
-- 
2.56.1

