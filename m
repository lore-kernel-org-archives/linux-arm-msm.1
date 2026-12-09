Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796855345;
	b=3IhOq7HoeO1izFfZyGlHAEbKrJWliMt12OAXjsPMLPlChoBJ/f62/ufwGbBA6EbwWpui
	 1apieOnwXsd0KtHpmELt9ta1fM7zkq9TLZYhFWs0V/v3Xv7oSzkgF5QDUFRPmCEINv0KV
	 1DRr78WyNOx6xJJ4ojs1UzEwKSr+F+zCzsrCLEwJpUacZ7Guiw4tjzwu0aGs1rF94UHec
	 sE2C+iTsDEJBlsvhYxTMAysO9OphUdpUKufIPdrS1huWEqgu4KIWoRhdj+VLbslnAVCtE
	 Oo7sfoW40qHf0VHX1/Mz4xM9g/Elg9qi+qIo0TmjGqTJF2fUh7RiZ2OTfNd9uy/2rww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796855345;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Trk1XVivErdZk5O6UL0KdwTdHaEX3byNtCLNEonZF5o=;
	b=h5sp+lyX2w0zK038MhDOnn0xnV7T40+XJpX+MG+kQWzrdgSpBO8d+AXt1ufxuLE08kx8
	 tsZOdDEHdod+oG674LGcd5Hk7GrqINfIZ6ldbjbOt0tTRrUTGT6mFF89j9Nl22yue57S8
	 zPYzpReXe5ZB4XwMu6W/QuNi9MsvgmBA0YwWOrHB+SzbGnNv1ZTToxNn3qr2kl8uoVAUu
	 Vkc87MMY1ecsks4t8xsMyhEWhE/EFtipQkxzbSpwB4lk3snUXq4CIxRdyVB4B7Et/CuWl
	 4nucbaFLK3ED2VdkmpKZAVJsg9jaUcS8/wamAUp86Pd0ocoJs+MrB6I+S3L5jk1Z+zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JospsfYF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AkBSJZGE;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73C20606A31A
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 22:29:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73C20606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JospsfYF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AkBSJZGE
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9Ltlbk715000
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 22:29:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=Trk1XVivErdZk5O6UL0KdwTdHaEX3byNtCL
	NEonZF5o=; b=JospsfYFts+LHy2tjZIqM1ebWLgED0Izo1N58SLkAnkdWrc0tE8
	tWm075sdhTXVcuhcnv8Mpy/UDS1WrY7ozp6mMSeiXgslCvUc+QTAReC/Lc2F7tbH
	uD7DNfy4/U/UcLPulu8S4JkTqltWXiQBhbjy9SGOjIEMzK4sKwb/SpG7kekdCkVp
	GkrA1T9tc+I5YoAXyGROjaQraOPwKv9PJa/F+iw8o+4AKUXEw1iuyVL5OkOp8o5/
	fakE9Qj3eNlDmstT89ISxyTbTyS4vzBPY6huBzKoHO4BJUmtf5owQXovL6ltcbSV
	vw9BiMWO7a5wmZ+3r9g/9oIIPyB7Ak8IouA==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf591av0t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 22:29:04 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b5361fb600so1229281a91.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 14:29:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796855344; x=1797460144; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Trk1XVivErdZk5O6UL0KdwTdHaEX3byNtCLNEonZF5o=;
        b=AkBSJZGEroROceU/SHYPO9XFXid1fUXz3zqEnudnDZ7L/tHjh1lx0Iqo3yVdQAtDyO
         ZdyqXtabXBAzXk1llERPzBDokYfFj+cnWIKsu4RIIHw+YR/fyee/E/6sQXHrVoIsH/lb
         oPoObn/UokVoO6874QStbkXruvAhQbSAz7EUOMBcM+dpXgKY6amTTx3kZmveP6dZ9tm5
         5SydLU1R5Zw3KSMxQeN9YMU4lGvy2gZHbMRHF1QlNH5050re/wKEmcfJIT3IFp1DM14u
         pVd/Mem8Xlqxn5rQXN6bcEWf39xbCyQU5YNhg6PVOxTXr+zViY1Mt9GE5Wtc9WYuB/OT
         9AbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796855344; x=1797460144;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Trk1XVivErdZk5O6UL0KdwTdHaEX3byNtCLNEonZF5o=;
        b=W4zQCfmPzMAEfO2/FKdL0Id9kzIATtPUmq6S35BzK/j+6L0gaITBHDwoLQu1XJ28vV
         2l98ffboiK999rwCSnlQNcBCT3XgIkjGAwNsLEVjEZXSmXHHWjmr+Bl+3kHrd9AA/Jw0
         C4WoeNU9V4o0xjFXNtdzQsSLqSyP6oD1OCsKA3D7ICqOJALl7N6Udx3EBwLap+yJGvSm
         ul5RYCaKYRU3Wvd5t371aJt4l7h6x22oLOsEKfOTLO0vbu4t9nlOtobBh6mTxcJJMyH0
         2rW30Xi+YBrZH0MeAeEc9YU0/pTqJBHkFe7UUZ1araMMhqe8wP3UrTC1haGms+aXATCp
         Vdrg==
X-Forwarded-Encrypted: i=1; AL+hErHAJmr19gVdBuzrNX26mw0/uFaRlexASwC+jjWvVxd+GMCddqLty/YaZTSVtooyGE/x54HRw1S0UuwRK9bJ@vger.kernel.org
X-Gm-Message-State: AB4q+uFXrshWCJ6bvGlybnxu/k6uE2z7/qrN6ifB3G4XnhlkN1XCQCuJ
	gPD7QN9chuxJIKFTOLHslJERrVP3X1ytgDwN/RSkr7ywCN64Hdm77Yfya9ursPCD7/LgwwPvHre
	50SxMdA5tUMvDhCzq5+iylFli8zR81X+zeMt5VlRokRhSPTJj2XWLqRvf8UsHglcR+whe
X-Gm-Gg: AZFdTZc6SV6GIuZEJ+ayMYq4phnwjMkawaaJXm5iRmskvrBWvUbKesoQlqJIC7/chKF
	Q88QwlsH9FgmRbQT/3BvGbMCFh5bZYuMRS/qnmxOTI5KdAOaPRTTK1N4J30ewBoxSOqZcPQ+6+/
	GIPP4eOrCwpND+lSDLPopzVSFWQCpJzQTn0qPpYOM1b9TNuzjFYHRkqYvfOcjezDqJl6aotBdIq
	qGHKxp2hmO3OoGFieYZ0VpSqmuSpr1Q2JO5JfFy4YPzgLgRGn3WIFFgagwkrGKhNGOQUGJ3jcU7
	rFeG5HlNe9Cr650hINADlLYrqijInyyV3/5WnuxI2imolth67hY1WK5y6CDS9xi9M2jyGampFBW
	GdAUiPYxuIiZO255cLw2GFR+C2/PYg2DeI6+VVWpDM9U89eh6I6bLmdBIQGDw+/Q8wxUMX9meB0
	GLS1yDEGJuRjBYmnl1jVDz4g+dwFjlI7iOddv5LhCw1MoOxSYsVmdunSiPHGa6
X-Received: by 2002:a17:90b:5546:b0:3ac:929e:691 with SMTP id 98e67ed59e1d1-3b86f308b28mr4312584a91.17.1796855343710;
        Wed, 09 Dec 2026 14:29:03 -0800 (PST)
X-Received: by 2002:a17:90b:5546:b0:3ac:929e:691 with SMTP id 98e67ed59e1d1-3b86f308b28mr4312565a91.17.1796855343220;
        Wed, 09 Dec 2026 14:29:03 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net. [67.168.198.145])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8a0200cb6sm410355a91.1.2026.12.09.14.29.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:29:02 -0800 (PST)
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
Subject: [PATCH] drm/gem: Add some cleanup
Date: Wed,  9 Dec 2026 14:28:50 -0800
Message-ID: <20261209222850.1572823-1-robin.clark@oss.qualcomm.com>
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
X-Proofpoint-GUID: kDYJW3qigfhJyiAo38dIgQmbtiNVHurM
X-Proofpoint-ORIG-GUID: kDYJW3qigfhJyiAo38dIgQmbtiNVHurM
X-Authority-Analysis: v=2.4 cv=B4MsQ+tM c=1 sm=1 tr=0 ts=6b19d630 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=K3_YPpXzQf2qwYZgzNcA:9 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA4NSBTYWx0ZWRfX33ECzBJsE9/A
 xO2YG5jat8gpAEDT/wvyL188RvPF9RAFousMnsKBtUZvXvbqnHNWbCjNYvSGdQj/1lY7NwGGPYC
 J2StYFztie9KmAvPygziTtVJOs3LxpM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA4NSBTYWx0ZWRfX3tMWN03U8XX4
 DjnjEp7Tkah6dRDwsFJY6LXS6sb4Wo5EvnxERg/FQW/ye7xxQoUP9GRSzxwUDsIoKKt5zM3JjYj
 YB3cMyhDvfi/NcxiQS+r4TpzO4YT5aFTY8K1EWVc3bCtrLt0QkHBRpAMi9icRSDuE3ChEokhP9f
 DK2yI5pmNI9VpfyjGaH4lYAFdXdCw1yQ4wIU4j+Fh89qabaYm4S63Vq/Kz7Vs/b+q2zBTNtsJDW
 qNkgY53Gr4UzOYxm6CsjMndiXiARU0OjeyfL1YCeBjWnOBWiIxYIKMITeYD3PeXyEnB/8/1cVIJ
 BbS/wfNz0Wqf/9tlJBLXByyZOs+2vLaP2HMmRaqYVUukgJkGRHxKfrQNu4CUMu521PrRDB+kgRN
 LU6V32B4iAh090gCJiTrQmwqGAMiSTj9WTPm5kp92A6VFoPki27NUyIB5h+GPMPQnWkyhyqgV7H
 CeV/g2OOEcT+lmDsjUw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 phishscore=0 adultscore=0 impostorscore=0
 spamscore=0 lowpriorityscore=0 malwarescore=0 clxscore=1015
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090085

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
index ed329408acbe..93da7144d158 100644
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
 
+DEFINE_FREE(gem_put, struct drm_gem_object *, if (_T) drm_gem_object_put(_T))
+DEFINE_LOCK_GUARD_1(gem_ref, struct drm_gem_object, drm_gem_object_get(_T->lock), drm_gem_object_put(_T->lock))
+
 int drm_gem_handle_create(struct drm_file *file_priv,
 			  struct drm_gem_object *obj,
 			  u32 *handlep);
-- 
2.56.1

