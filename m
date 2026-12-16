Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797454446;
	b=n6NE9Jk1Nyi6aZoqTk8Dff80r7aA6cPbzgAhatTTdAd66O6Eq1znPHUhnJuXZQFxVXnr
	 19BtRDtvaSmUjA9cKqKEdiRySCkO7rf/rqesdQs3BNDD68EJKYDvu9wCxlqyzGVM0UmqE
	 YUD8OiCnhSgY8nwEOagBqN9Q864AXcZ7qatM6FKUsLCLyb6k71e2msKeAhdiiJ0uEBtR7
	 r8p/bPPJ4UqMO7NTh2K5sPc4nyS7yqkH9DJdgVW4J2nHwPdjHD8RpOdd43GOoR0yFjLm7
	 A1zuFh4LpvVs6kRshUcmL3321lhSPw3Np16kk+QGywUFkZCKC8W3HjyvcnjDWejUIQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797454446;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=wC6nJcbRqNmD9+ZzEp0ZlisnUyNS0qaBuP7sxNo3ONM=;
	b=BzlSM84EtY6WVo8dq7o/aE8Yv0rUA//nfKvpF52utLa9gX8gCywp7c52txocSvKsy1dV
	 L4lYk0rlZtvuLFe/HM244s0iOg6ldMzvOPyVOhNh8sXIG0IfbCEVxmpztSFn9n541Nikx
	 2sSShtTPypROEuNG8gQ9dp9i2eDszHannWVgnUCC/SOBfWW7vVqPbuvpxC5aHuVYnEzFR
	 hmx/Bnz6fDrY3puugYmZDgQgfKkp1eguxuzN7hJ+qbb/4lYgB9B9lkLpykc9y4y1LjXHM
	 hoo1LyOY1d8wUMZrMeSN0bV1vubBvHMeBrT1KUuR5LlEqappGO/lSTZT3GGOzu9hB3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UNozcMT0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="E18N/+Zd";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88C8360A2603
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 20:54:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88C8360A2603
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UNozcMT0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E18N/+Zd
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6ihO2540306
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 20:54:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	wC6nJcbRqNmD9+ZzEp0ZlisnUyNS0qaBuP7sxNo3ONM=; b=UNozcMT0PfFDgIuk
	0BkFhcFH0Wq+dXBfrT6N938tfDQgVZLfq9eKHBOVIgMl+WxN/ifvGZtrW+KtV8Dx
	Kq24F2x8Bg82swtVkZu9IurCmV7ySTavotXEt9SVwOleocofXVKYYxWCHa2f+Y40
	/0o8YJbCcY7EyEAU12jXp+VR6mboO3ewinRVZz1fAXSTOSfCwQElUFzo4FoD6xJA
	CmnkIOFq3sarlLBwamAxESz0O30M1FlPgM81WCTovQb7rGfReeyUIoTaHHXl5YD2
	4Q4NiVxx+gSWlhFtBaqTWtFQJsxW4m8X7/S0VmtgCnEwbwcYZD67YlI6jFK8Msak
	28DMlQ==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9h1pm8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 20:54:01 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7d2d5cc693fso361786137.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 12:54:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797454441; x=1798059241; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wC6nJcbRqNmD9+ZzEp0ZlisnUyNS0qaBuP7sxNo3ONM=;
        b=E18N/+ZdcZTQYSRAnMAx+e4sVF9/DA4ffJvwQuKikziNBJfJ+dFELVk92CBzChi9Q4
         zRR20tdv8s7gyUcnpMEfzMNNRxyASgpINRdQFuF0NkrT4+36SR/qlxEShhzrWsFCrbwD
         Gl8tZYx5ZXDyi/iajiA1T6ETqXKuKJoOKdcuVM2ay/Mxbs5gP5/qJHXSfq6Jwe7iC3FO
         pYIwUu6E+mn8rzmmHNISBRuwN4jlNh0NZqvZNXgJ6eOC7VHI+jD6OCnXmd925y4YGiNd
         iyQMVZkh92BK7VzvFCAIN79LqRdqHfNU8pnZeEsZuvxooL4yeE6ZjlxwqxtHH9X4xiEJ
         WEWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797454441; x=1798059241;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wC6nJcbRqNmD9+ZzEp0ZlisnUyNS0qaBuP7sxNo3ONM=;
        b=oGAem4HIO/uzS5zN4Xzv8Gqk1tlvz38jLcL0ZGnA4VqZKci6Ag/+RidZ5/KH58rubE
         yfVOWW/B1YdiTMWvyQz7oMDf5Z6wHjmC92cbExlZsY88WlZ4/XyC8+XcrYchDA55K0oA
         IfjshSqgg3d2TYK4/gAH9BNvQttqIOo90kGYHLVCKmBAe+WTP0A/s66DjgSEEH3FobDL
         Ic2ANY9c+CEie3cUv+ygSGS3PA04tzhTUOO4hYbFVAc5tci978TXa+BnnUUenIFuHmhJ
         cK2jGokpoKBKjzD1vY8PvDWbBzKCx7msf1H1KiktWGxjokjEtGJuPIrN1M4kEG1cdOJy
         cXvw==
X-Forwarded-Encrypted: i=1; AL+hErEZcEWmKzGttzt4Wc/7fi3xCzV5atb6/OUUk/ctQtV/M+RL/Tztd1bF/dMn7Bw3lA1b2lO5Sf21/AgKyEZR@vger.kernel.org
X-Gm-Message-State: AB4q+uH2L6475js/hujLf4LPyRQ2KG158zFDhnhDkkue7mhu18iyCP0t
	Deva45y+vB+zlRLQjmGUhOV2ejtMRWFGkS/CwNPGlyKUDfvr5NOdO8n7+fY+BKYuqHTNZrAPhQU
	9IBj6PR+ppY8H2cATneEPK44hhHaJQCs7oJZTK5e7svcxZ//JsdsI95xynsT6/cGtgV4G
X-Gm-Gg: AZFdTZd/o0ip1IllSvZrw0vr2iu/6mQ+K+cGWqZD3wWEfSPEbSZDgx/Kdty6MdtcPzM
	Z/hDsc7sZ9fdFeWPGgkI0CSHDyLIrIFRMw/hvc4nGQ/yxS6mp9PXDFJFCX4XVFce6uhRmPxk2i3
	3I5ZG5roVFpRIT5k+KEyiKLEGIYMEqzNOLeVYccT/Ko0njZDH/q8iwH3SvxUwrH7pIxMpb+tjGH
	NgG4Y+OE2ODaB27WxMX2yYjAWTeYxfcXmirSbT8aldjDFviJztojGbDw49qalOYRO4xxTcq9LpO
	2YYv7lo3rwRR3QyLQW35a225eBRCNuLfG9JGkyTt9f+5+O/FlWo3aSfintL/gSDE98NoNR8gxtY
	4/ITcnP68awKsSn1X3JrMGDC5ognUpH6qxhhFgFhZFATNcPcrGQA+vPflZ+AFHx0WmLx0p1aw6O
	YQ6y9yLYL3CfHElEgikNfi3r7k+QLIpD5YixKT9jsc/o7ZfL9dJI4ABJ3LkrFLTyJhgYkmpqI0m
	8TQpr8taBwalQ==
X-Received: by 2002:a05:6102:418a:b0:7db:b99e:b7e9 with SMTP id ada2fe7eead31-7dbcfe62741mr2310772137.5.1797454440604;
        Wed, 16 Dec 2026 12:54:00 -0800 (PST)
X-Received: by 2002:a05:6102:418a:b0:7db:b99e:b7e9 with SMTP id ada2fe7eead31-7dbcfe62741mr2310766137.5.1797454440091;
        Wed, 16 Dec 2026 12:54:00 -0800 (PST)
Received: from localhost (2a01cb0807de0d00b3e43f06996e032e.ipv6.abo.wanadoo.fr. [2a01:cb08:7de:d00:b3e4:3f06:996e:32e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5ce08sm7965779f8f.21.2026.12.16.12.53.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 12:53:59 -0800 (PST)
From: =?utf-8?q?Lo=C3=AFc_Minier?= <loic.minier@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 21:53:38 +0100
Subject: [PATCH 4/4] misc: fastrpc: Return the remote heap only after the
 DSP has shut down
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261216-b4-fastrpc-ssr-defer-v1-4-f8c02fdbc0e1@oss.qualcomm.com>
References: <20261216-b4-fastrpc-ssr-defer-v1-0-f8c02fdbc0e1@oss.qualcomm.com>
In-Reply-To: <20261216-b4-fastrpc-ssr-defer-v1-0-f8c02fdbc0e1@oss.qualcomm.com>
To: arnd@arndb.de, gregkh@linuxfoundation.org, andersson@kernel.org,
        ekansh.gupta@oss.qualcomm.com, anandu.e@oss.qualcomm.com,
        srini@kernel.org, jianping.li@oss.qualcomm.com,
        mathieu.poirier@linaro.org
Cc: linux-remoteproc@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        shengchao.guo@oss.qualcomm.com, linux-kernel@vger.kernel.org,
        regressions@lists.linux.dev, dri-devel@lists.freedesktop.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=9655;
 i=loic.minier@oss.qualcomm.com; h=from:subject:message-id;
 bh=LcAKnSEI1fYFu0hq5PGIPMlI3iODsh1EB9h9LsJM5/M=;
 b=owEBbQKS/ZANAwAKAfEUCEwIYRERAcsmYgBrIvpe3w+Y9MkY3m1NV7P2AG8nvO7QME/n7d10+
 gvEGLf23xuJAjMEAAEKAB0WIQTqch7pmdMTXwhg5UXxFAhMCGEREQUCayL6XgAKCRDxFAhMCGER
 EdL4D/4rbOdYBX9b7Y8vSi4ofi60pOwX/IHtLncKWcZ5DlecIaYlsjv8Es3ZRGMTH6Ta8MAvPD/
 qe4NR7/c2QG8Y2Z5uU3x/D4oXsXGDTexpONF7tiZ89uZeKSlA0M/FLxctm7bCOnL0UKI1h6eATm
 XGD5oYjDpuWQIaptQfEl40zqWXJiY0pYZjThyKqOYDGnVMiizFJryHDMxOJSWgZoc70xtjMojMg
 SqEgaYjaujVp2G5aUAgvVyJphsxoEoz5s/aL0IKQhcPHJfbXB36e6gi/qYlnJRHBfzWHC3GUyf1
 Str6/av1Zu/YyiNgkjKLQoIRhpxgZRiAncTsIxUbTThcvm/XEu8JUMv2D0L1zMTGjfI1oIaJP2/
 LZEq+w4sFN8eH5AOU//lCsv5IptfhbY4Q7xGTOPWlpWD3WvKelrNkBjmbOhA2VEK50QeSE+h9jf
 s0f4GV7q2yB5k11Yvquv39T6nhsI/URMt/rokbeP6Vk7vRT5allbOrHosmZCz3Ihj3Ww4D7/3km
 zI0ttDUuitWyH3JtzJ4tL8+aGZmVWw4zBcZmdVNDwnzCU5Saurt9uLMmr5KewcwFsnAPeQVCqYv
 eTo7Aktx3YMzaaTH722FrgPha3SYk0OpIGuOHW3WRQP7NY/hDpFNA2640LFXjwZxEq8LV6ieTIX
 +2lusGVo3e43Psw==
X-Developer-Key: i=loic.minier@oss.qualcomm.com; a=openpgp;
 fpr=EA721EE999D3135F0860E545F114084C08611111
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA4MyBTYWx0ZWRfX7UyPjlamfKqm
 68OgtAN+KXNst0bbTrR6TbOxD7PGhsmd8Qwdpn1MbjhUMqh/X33A8OSHlm+f3+x9rKzuE/CFvLj
 ynoCQVjl2OUbsQNaq9lIREKxhpQkMHd79vsU9oRCviYH87ylMoTbZBhk+4kY9Me5s4HkM8udCk/
 7oGjfuMRP0439+lvX7o4lvJctd8xCytLrvowHAW3O3xYVTQ6Kd7jaXnIIFaVMRP8Flu6s4sykRf
 XYo9sOj4CETBNQ5LLK7R+2Sc5BTuW4e9szk194juF9Jjd2Re74I2I9H4iQn9qjbGJYjcKIsz3ku
 TzDzoSTAxXeB76yZgUHgoS/IDDmsy5+zem8263lXa2OnXrt6OxkCFQprC8ksos9wfOBjyzuzghl
 D9cvLGToBgm21lTLpDfZGLtc1BDQ5tl4QiAS8XB3Jp9Wcsi1JNpwjIcH3GSiWxZiQVWBUgQlLSl
 ReWCHjodcaH94glahEg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA4MyBTYWx0ZWRfX+f4aKhtsDao0
 2fyKhmop3xp9KxWWBaVHcT4Fz1eQV6/FCb9szcZLZtFak3lNn+icF0Dn0JGuYizVpdz+li0r5Lf
 CM182MNJMVrcSPJD7/0vC1Im8rrkdhs=
X-Authority-Analysis: v=2.4 cv=Xv5vqlF9 c=1 sm=1 tr=0 ts=6b22fa69 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=Ub98ecZB28WE55Ph:21 a=xqWC_Br6kY4A:10
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=bV7A6dp6JnN5dt26xnoA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-ORIG-GUID: GreR3_lu8WRRfchoZx-Dv-VuEs-owZZE
X-Proofpoint-GUID: GreR3_lu8WRRfchoZx-Dv-VuEs-owZZE
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 clxscore=1015 impostorscore=0 malwarescore=0
 adultscore=0 suspectscore=0 bulkscore=0 lowpriorityscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160083

fastrpc_rpmsg_remove() runs from rproc_stop_subdevices(), before the
remote processor is powered off, and returns the Audio PD remote heap to
HLOS at that point: it assigns the heap back from the DSP VMs, or, since
commit 5bdab8e3f765 ("misc: fastrpc: map ADSP remote heap into remoteproc
IOMMU domain"), unmaps it from the remoteproc IOMMU domain. The DSP may
still be using the heap then.

As for the in-flight contexts, record the heap when the channel is
removed, and return it on QCOM_SSR_AFTER_SHUTDOWN, or at module exit.

The heap is a fixed reserved memory region, which every probe of the
channel assigns or maps for the DSP. When a channel is probed while the
heap of the previous channel of that remote processor was not returned
yet, the processor was not shut down in between: the channel was unbound
and bound again, or there is no SSR notifier. Keep the heap assigned or
mapped as it is then, rather than assigning or mapping it a second time,
which would fail.

For the same reason, the probe error paths after the heap was set up
defer its return too. A failure to set it up still returns it right
away, as before.

No failure was seen from the early return on a Glymur CRD, but an access
to the heap by the stopping DSP would fault.

Fixes: 9e47ad9c562e ("misc: fastrpc: Allocate entire reserved memory for Audio PD in probe")
Fixes: 5bdab8e3f765 ("misc: fastrpc: map ADSP remote heap into remoteproc IOMMU domain")
Signed-off-by: Loïc Minier <loic.minier@oss.qualcomm.com>
---
 drivers/misc/fastrpc.c | 144 +++++++++++++++++++++++++++++++++++++++++++------
 1 file changed, 128 insertions(+), 16 deletions(-)

diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
index f5a9d7cf865c..cbd03bab4507 100644
--- a/drivers/misc/fastrpc.c
+++ b/drivers/misc/fastrpc.c
@@ -385,10 +385,11 @@ struct fastrpc_user {
 
 /*
  * A channel is removed from rproc_stop_subdevices(), before the remote
- * processor is powered off, and the DSP may still access the buffers of the
- * invocations it was handling. The DSP-response reference of these contexts,
- * which frees and unmaps their buffers, is therefore only dropped once the
- * remote processor is down, on QCOM_SSR_AFTER_SHUTDOWN.
+ * processor is powered off, and the DSP may still access its remote heap and
+ * the buffers of the invocations it was handling. The DSP-response reference
+ * of these contexts, which frees and unmaps their buffers, is therefore only
+ * dropped once the remote processor is down, on QCOM_SSR_AFTER_SHUTDOWN, and
+ * the remote heap only returned to HLOS then.
  *
  * There is one instance per remote processor, named after its SSR name and
  * kept for as long as the module is loaded, as that event comes after the
@@ -402,6 +403,16 @@ struct fastrpc_ssr {
 	/* Protects ctxs */
 	spinlock_t lock;
 	struct list_head ctxs;
+	/* Protects the heap_* fields */
+	struct mutex heap_lock;
+	/* Remote heap of a removed channel, not returned to HLOS yet */
+	bool heap_pending;
+	bool heap_use_iommu_map;
+	phys_addr_t heap_addr;
+	u64 heap_size;
+	struct device *heap_rproc_dev;
+	int heap_vmcount;
+	struct qcom_scm_vmperm heap_vmperms[FASTRPC_MAX_VMIDS];
 };
 
 static LIST_HEAD(fastrpc_ssr_list);
@@ -2825,6 +2836,89 @@ static void fastrpc_remote_heap_release(struct fastrpc_channel_ctx *cctx,
 	put_device(rproc_dev);
 }
 
+/* Return the heap of a removed channel, once the remote processor is down */
+static void fastrpc_ssr_release_heap(struct fastrpc_ssr *ssr)
+{
+	guard(mutex)(&ssr->heap_lock);
+
+	if (!ssr->heap_pending)
+		return;
+
+	fastrpc_remote_heap_return(ssr->name, ssr->heap_use_iommu_map,
+				   ssr->heap_rproc_dev, ssr->heap_addr,
+				   ssr->heap_size, ssr->heap_vmperms,
+				   ssr->heap_vmcount);
+	put_device(ssr->heap_rproc_dev);
+	ssr->heap_rproc_dev = NULL;
+	ssr->heap_pending = false;
+}
+
+/*
+ * On channel removal: leave the remote heap to the remote processor, which
+ * may still be using it, until fastrpc_ssr_release_heap() runs after its
+ * shutdown.
+ */
+static void fastrpc_remote_heap_release_after_shutdown(struct fastrpc_channel_ctx *cctx,
+						       struct rpmsg_device *rpdev)
+{
+	struct fastrpc_ssr *ssr = cctx->ssr;
+	struct device *rproc_dev = NULL;
+
+	if (!cctx->remote_heap_size ||
+	    (!cctx->use_iommu_map && !cctx->vmcount))
+		return;
+
+	if (cctx->use_iommu_map) {
+		rproc_dev = fastrpc_get_rproc_dev(&rpdev->dev);
+		if (!rproc_dev) {
+			dev_warn(&rpdev->dev, "failed to find remoteproc platform device for heap unmap\n");
+			return;
+		}
+	}
+
+	guard(mutex)(&ssr->heap_lock);
+
+	/* A release still pending is for this same heap */
+	if (ssr->heap_pending) {
+		put_device(rproc_dev);
+		return;
+	}
+
+	ssr->heap_pending = true;
+	ssr->heap_use_iommu_map = cctx->use_iommu_map;
+	ssr->heap_addr = cctx->remote_heap_addr;
+	ssr->heap_size = cctx->remote_heap_size;
+	ssr->heap_rproc_dev = rproc_dev;
+	ssr->heap_vmcount = cctx->vmcount;
+	memcpy(ssr->heap_vmperms, cctx->vmperms, sizeof(ssr->heap_vmperms));
+}
+
+/*
+ * The heap of a previous channel of the same remote processor is still
+ * assigned to, or mapped for, it if the processor was not shut down since,
+ * e.g. when the channel was unbound and bound again: keep it as it is.
+ */
+static bool fastrpc_remote_heap_reuse(struct fastrpc_ssr *ssr,
+				      phys_addr_t addr, u64 size)
+{
+	guard(mutex)(&ssr->heap_lock);
+
+	if (!ssr->heap_pending)
+		return false;
+
+	if (ssr->heap_addr != addr || ssr->heap_size != size) {
+		pr_warn("fastrpc: %s: remote heap changed while still in use\n",
+			ssr->name);
+		return false;
+	}
+
+	put_device(ssr->heap_rproc_dev);
+	ssr->heap_rproc_dev = NULL;
+	ssr->heap_pending = false;
+
+	return true;
+}
+
 static int fastrpc_init_reserved_mem(struct fastrpc_channel_ctx *cctx,
 				     struct device *rdev, u32 domain_id)
 {
@@ -2860,6 +2954,12 @@ static int fastrpc_init_reserved_mem(struct fastrpc_channel_ctx *cctx,
 		if (rproc_node)
 			cctx->use_iommu_map = of_property_present(rproc_node, "iommus");
 
+		if (fastrpc_remote_heap_reuse(cctx->ssr, res.start,
+					      resource_size(&res))) {
+			of_node_put(rproc_node);
+			return 0;
+		}
+
 		if (cctx->use_iommu_map) {
 			err = fastrpc_remote_heap_map(rdev, rproc_node, res.start,
 						      resource_size(&res));
@@ -2906,8 +3006,10 @@ static int fastrpc_ssr_notify(struct notifier_block *nb, unsigned long event,
 {
 	struct fastrpc_ssr *ssr = container_of(nb, struct fastrpc_ssr, nb);
 
-	if (event == QCOM_SSR_AFTER_SHUTDOWN)
+	if (event == QCOM_SSR_AFTER_SHUTDOWN) {
 		fastrpc_ssr_release(ssr);
+		fastrpc_ssr_release_heap(ssr);
+	}
 
 	return NOTIFY_OK;
 }
@@ -2942,12 +3044,13 @@ static struct fastrpc_ssr *fastrpc_ssr_get(struct rpmsg_device *rpdev,
 	}
 	spin_lock_init(&ssr->lock);
 	INIT_LIST_HEAD(&ssr->ctxs);
+	mutex_init(&ssr->heap_lock);
 	ssr->nb.notifier_call = fastrpc_ssr_notify;
 
 	/*
-	 * Without a notifier, the references are dropped at module exit: for
-	 * the in-flight contexts of a channel, a leak is better than freeing
-	 * memory the DSP may write to.
+	 * Without a notifier, the references are dropped and the heap returned
+	 * at module exit: for the in-flight contexts of a channel, a leak is
+	 * better than freeing memory the DSP may write to.
 	 */
 	notifier = ssr_name ? qcom_register_ssr_notifier(ssr->name, &ssr->nb) :
 			      ERR_PTR(-ENODEV);
@@ -2971,7 +3074,9 @@ static void fastrpc_ssr_destroy_all(void)
 		if (ssr->notifier)
 			qcom_unregister_ssr_notifier(ssr->notifier, &ssr->nb);
 		fastrpc_ssr_release(ssr);
+		fastrpc_ssr_release_heap(ssr);
 		list_del(&ssr->node);
+		mutex_destroy(&ssr->heap_lock);
 		kfree_const(ssr->name);
 		kfree(ssr);
 	}
@@ -3066,6 +3171,12 @@ static int fastrpc_rpmsg_probe(struct rpmsg_device *rpdev)
 		}
 	}
 
+	data->ssr = fastrpc_ssr_get(rpdev, domain);
+	if (!data->ssr) {
+		kfree(data);
+		return -ENOMEM;
+	}
+
 	err = fastrpc_init_reserved_mem(data, rdev, domain_id);
 	if (err)
 		goto err_free_data;
@@ -3086,16 +3197,11 @@ static int fastrpc_rpmsg_probe(struct rpmsg_device *rpdev)
 	idr_init(&data->ctx_idr);
 	data->domain_id = domain_id;
 	data->rpdev = rpdev;
-	data->ssr = fastrpc_ssr_get(rpdev, domain);
-	if (!data->ssr) {
-		err = -ENOMEM;
-		goto err_free_data;
-	}
 	dev_set_drvdata(&rpdev->dev, data);
 
 	err = fastrpc_cb_devices_create(rpdev);
 	if (err)
-		goto err_free_data;
+		goto err_release_heap;
 
 	if (data->domain_id == ADSP_DOMAIN_ID && data->sesscount > 0) {
 		struct fastrpc_session_ctx *last_sess;
@@ -3160,10 +3266,16 @@ static int fastrpc_rpmsg_probe(struct rpmsg_device *rpdev)
 	spin_unlock_irqrestore(&data->lock, flags);
 
 	fastrpc_cb_sessions_invalidate(data);
-	fastrpc_remote_heap_release(data, rpdev);
+	fastrpc_remote_heap_release_after_shutdown(data, rpdev);
 	fastrpc_channel_ctx_put(data);
 	return err;
 
+err_release_heap:
+	/* The heap may have been kept from a previous channel, still in use */
+	fastrpc_remote_heap_release_after_shutdown(data, rpdev);
+	kfree(data);
+	return err;
+
 err_free_data:
 	fastrpc_remote_heap_release(data, rpdev);
 	kfree(data);
@@ -3189,7 +3301,7 @@ static void fastrpc_rpmsg_remove(struct rpmsg_device *rpdev)
 		fastrpc_notify_users(user);
 	spin_unlock_irqrestore(&cctx->lock, flags);
 
-	fastrpc_remote_heap_release(cctx, rpdev);
+	fastrpc_remote_heap_release_after_shutdown(cctx, rpdev);
 
 	fastrpc_cb_sessions_invalidate(cctx);
 

-- 
2.53.0

