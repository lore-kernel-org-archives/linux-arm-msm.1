Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796276505;
	b=IwvBK2I15PVjnLlvJ2CCmGsDBOb8HJoQwU+trXfoZEM19mSZxZ1YSysiaPgKC0RgGpA/
	 TbRTsld1yeg6YEgwBFBqkA9wHvsUm/m2fnoavhX6VWYgSFWu8iibTninZNWa5dbp3ePT9
	 kmJn/GsUfpFE15jRTgxuAa/OP9nearos5CXrlHIditDmHIj5m8gxkpBRf7Jw5/u76X2r/
	 2Ro01jiFpCC7QXe98dQZ9CrMg7gtxTeg+7mWKSGW066toWHqlqJALcYyyI7Ucr4h5PfTB
	 b3CY1SxwS+HWkslo2GEi3WPf+9HtT1tKkX4vvGUhO9FPcQRsTSXPoiDrQ9GnoG3DBMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796276505;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=zYMALDmQc7vybVXHv4j2+F1dEfKQsYRaeXvwpexY3hQ=;
	b=g1oBjpPygRHtx42xTNRDot0gE+f7gFVl4M90ZwCoI8ShkSeM62RKMtvwZA6kB8LCZuqa
	 wJvsgWYw//4V+9/DQFYa1SR5+QnM3xrB5n/RKJKAYMGjfeLg1byajs5nDD1ns6MGyTlVH
	 JKqWHec86xD/4oJ/BjMArIGBlZHIow4HOttAZjiYJQOJQXmFD76tfnxxmcKyPri7ok1um
	 9nEby3T+XORuAl7fKjz2BqOHXFeuxLdJXpwCtfwOmJVJ7uS9Js6zhN3FZVye2Kuukr+tX
	 u6u321JdQ5/z2B5seCBeDXkIOVGEDicd5ae3xDNaxyM0Bsqs0kECZ7CeKbvmWSmmA1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WVcosM3X;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iw2t1cpS;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4BE8606A32F
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 05:41:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4BE8606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WVcosM3X;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iw2t1cpS
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3367QQ707836
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 05:41:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zYMALDmQc7vybVXHv4j2+F1dEfKQsYRaeXvwpexY3hQ=; b=WVcosM3XtqhUNF23
	3XbxRpEMWTWgdP7vVvEgVUolDi3w0hfSHdBqNuOaom1t6UESepwKuctLMwfvzvXh
	3zNwiALaMAGay0aZJPDHgLk5e47pjIvEeHsBFqDSI6btjBZ9NOgG19exeLRSA6C9
	FF1nsVHWEwq5HilOnyFz/e/g60XyVCakk9aZ3Zp0D2ks8xSw1Nf2wmwOgwWSBlF9
	Lb7as9R4+V/MRZnJWq7m0UIIMC/9XkVBhomNm37J0JwlTvRN9M0OFK0S5viSGu5E
	/BxIreUI3NoakAaxzVavDnrdc8Ms7tcQ8U4GmfdegcKl0W0e9l8nq9TQTGwAxy+j
	WwDsxw==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jaqrtakbj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 05:41:43 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b539019e1aso5845437a91.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 21:41:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796276502; x=1796881302; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zYMALDmQc7vybVXHv4j2+F1dEfKQsYRaeXvwpexY3hQ=;
        b=iw2t1cpS0/WrGQ7fp8a919vlNI3yq1Oa0CogY9kaW7TAEYhkOknqNMqcNQ7/PS/yGb
         Cu7f3dG1ypleGaw9MB0ebOrJpNYBsSWX/2sxXi1l0V4OBOKVTGtX9JS8P1LRWTMqqU3H
         FsaUEMvQK8GWWmFoX36jObMwOKYLSMKAfQGxwfwupP1xz55qaOFyGVB7I1RoegwjLRpn
         A56pnWzKRRfRyRG5+IOW5XOjUHzTaZ9mEoamcXT1h+KTN/YXAC0moxeemIStIjSvblsL
         mrrbkE137IY/Ie7O5N+y3qkZqbZX/xFreUu9Jra3/hb4bvEZ9G21pluZAOMPefdsLX7h
         KJHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796276502; x=1796881302;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zYMALDmQc7vybVXHv4j2+F1dEfKQsYRaeXvwpexY3hQ=;
        b=bFPYtFQgD5w7judQB3jIaXF31CntsHkr9ldsff57FPiyd8iJdeXelIqA2YRgFiQq6d
         qgYQG1qRyefiBnWy4FK92rhJhxPQUq0SC7b/ceQWnU5fZX0buZ1wLVYqXvRGxY0i3bPE
         1nGwwXnKMWZouhCj13qQXmPXE4tmavS2srBWmb2KPeGn+DdLEhqnkC6BPqvRicayuwgs
         NIkQzyQKeIiW+rJUJYQ6tOUKUkTkYx3bYJwE2ukfMBMErXgQI1nlP4Tl7Nd47/BMMUAk
         UAbyR12K5thAYXdwBnzAjTv6Klsu2af3ar/p1F9sOWBSa6afr7602nJAqQZXVz2XiBJi
         Xz8A==
X-Forwarded-Encrypted: i=1; AL+hErF40r/ii2m5MC1rEKkEzFLp2OW3KjHFPLcVOUtFBUCrCpQZHruH8Qpcs/62EqegkYQRDwbWLzChjM5P6UK7@vger.kernel.org
X-Gm-Message-State: APuU4Z9yWUnqvD+5+ZCFJIr8bu0uW1xhWT2MQiNSp5QRn+P0Lh1Sb7qy
	WJ/5sEn0flpxtvCBhNVJDq7GaxddMHsq2cTWy4gc/vXvU+ZNFoMhqPFKkIaVA3oFWsseMDhs43F
	rBd8bldVY+FDQePUvtuvhB6A9QSaiebvA2lOd+ovYhnjSl7MDL3SPnTWHBCaMGsVpqNxf
X-Gm-Gg: AZFdTZcwu//0EuRDkdo5GglAcPAEQV+MR7W+SW7mTIleGO7p5yt0Awj5VpkszgoOF/m
	qe+MENasLtKwalSZaCt2/XAudGiJGnMbVH26afOlX+r8sIFqlFwinoyNYBJa3JgqU3uHeF6alnI
	1t+3HyDMQZAmYlGMHRzF3aPmckIcEP3rsmxc0WM3wNMZaPkhWPXT/RzO979oxbtnMtqTy8jFDpr
	aR0wY18D0dRp2p5Zm33AA4864zW8cCwC5jvxZI59ZHEX/rD1pmnn0meBmneom8l5BzVJtEYCldP
	uPg0CRHZQjcdf293MhKlciGnMT0qEQsKXy5U7jP71Grx2ttRUUoea66UWvq7JG1tCMpVyleFJdz
	3NMl+Jg0fK3CFS9oNlEln+diesoi+qtrckm47owK4DA6HIaOGbheqHVltkQT2mWzG4lrccV5E+Y
	YAiZVwVQ==
X-Received: by 2002:a17:90b:2416:b0:3b4:c66c:ba01 with SMTP id 98e67ed59e1d1-3b4c66ce8f8mr22540807a91.50.1796276502470;
        Wed, 02 Dec 2026 21:41:42 -0800 (PST)
X-Received: by 2002:a17:90b:2416:b0:3b4:c66c:ba01 with SMTP id 98e67ed59e1d1-3b4c66ce8f8mr22540791a91.50.1796276501931;
        Wed, 02 Dec 2026 21:41:41 -0800 (PST)
Received: from hu-ekangupt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d2cec5sm2448751a91.4.2026.12.02.21.41.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 21:41:41 -0800 (PST)
From: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 11:11:30 +0530
Subject: [PATCH 2/2] misc: fastrpc: use fastrpc_cb_devices_destroy() in
 probe error path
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
Message-Id: <20261203-fastrpc-probe-ordering-fix-v1-2-b5e56e5c895f@oss.qualcomm.com>
References: <20261203-fastrpc-probe-ordering-fix-v1-0-b5e56e5c895f@oss.qualcomm.com>
In-Reply-To: <20261203-fastrpc-probe-ordering-fix-v1-0-b5e56e5c895f@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Vinayak Katoch <vinayak.katoch@oss.qualcomm.com>
Cc: Bharath Kumar <quic_bkumar@quicinc.com>,
        Chenna Kesava Raju <quic_chennak@quicinc.com>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-kernel@vger.kernel.org,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796276490; l=1264;
 i=ekansh.gupta@oss.qualcomm.com; s=20260223; h=from:subject:message-id;
 bh=TUeAU4feEY0HwRw9HbKt1WN9A0hDudJ0vGNfUuajXJQ=;
 b=uyvZb57o44Gb6mGP/wyHGwUck2VJ7U6LRwcQ2FMEHnlAJxkPPDGnOlCc1GeXhb7+9dqw99fUY
 DZDYjDUIT9WBV4fXcfpT4dA0RtxJKEwhDeYEag5HEoHuNYw2vk8Z5jd
X-Developer-Key: i=ekansh.gupta@oss.qualcomm.com; a=ed25519;
 pk=n0SepARizye+pYjhjg1RA5J+Nq4+IJbyRcBybU+/ERQ=
X-Proofpoint-GUID: gy_fqJNvRUkl2MX2BXVXqUoLud6iytma
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAyMiBTYWx0ZWRfX6zkKjsd+I7pE
 l5mAzvdia/BzLyFpKc73/fPEh77tzUfQmvutn6GZibWTFhm4Jm1PmSLAoNxi5e5A4RatNCOeDRZ
 l2vMwuW5AfOFmaSNAnThnlFvbFDfPJA=
X-Proofpoint-ORIG-GUID: gy_fqJNvRUkl2MX2BXVXqUoLud6iytma
X-Authority-Analysis: v=2.4 cv=B54sQ+tM c=1 sm=1 tr=0 ts=6b110117 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=Q6Xc_6a07FCLXD9nkCYA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAyMiBTYWx0ZWRfX61ooUWXbNNXo
 sJdsMoo4KHTj/zMySWwa4PjFCBcVCkJnw5niT7jVNKHcJkmrOjz31m2cwHl/4cdc951WqwFl6Zq
 zns2Oi4l/qsIn4e6KGG2o5bHRtXt+gNiqwVfXWUmDGLiptcvsFxJKdRLkGpyrqAwSoZ2OTZpS0V
 F8GggOZj0Pq1KaZAXvJGwlzwI1gLxHhk00eL/nE5ncCCrYJzmvCJrlaPaE8ZrvJCHXptBADDO/7
 bnRpER/8O0k5ZEdxmRjVg1hGy9HstoVHhIz194RSPzEmugF0bc/g1zrQvljZnkL6JtJep0RrXeK
 8/3E31sL34DJZLU1vORmKFVZFTlDGI3yyox/uODd82SvGNr+gOhAGynbcYNVnp05jnzhY/QVjmb
 dYrNnB0XNfgT158HHXRJktDOT2rOqzcCIiNh3fw/QGfJvs1DopdV+iViqXH9VL80Gy8iNBTZMjX
 y8CUceg6eg5hM8+3wKQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_01,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 spamscore=0 bulkscore=0 clxscore=1015 malwarescore=0 phishscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030022

Since commit 81b3908cf7b9 ("misc: fastrpc: iterate CB nodes manually
instead of of_platform_populate"), the CB devices are created by
fastrpc_cb_devices_create(), but the probe error path still tears them
down with of_platform_depopulate().

Use fastrpc_cb_devices_destroy(), as fastrpc_rpmsg_remove() already
does, so that the sessions are invalidated under the channel lock
before the CB devices are removed.

Fixes: 81b3908cf7b9 ("misc: fastrpc: iterate CB nodes manually instead of of_platform_populate")
Co-developed-by: Vinayak Katoch <vinayak.katoch@oss.qualcomm.com>
Signed-off-by: Vinayak Katoch <vinayak.katoch@oss.qualcomm.com>
Signed-off-by: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
---
 drivers/misc/fastrpc.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
index cb0972722e08..ff8a94cc522d 100644
--- a/drivers/misc/fastrpc.c
+++ b/drivers/misc/fastrpc.c
@@ -2854,7 +2854,7 @@ static int fastrpc_rpmsg_probe(struct rpmsg_device *rpdev)
 		fastrpc_notify_users(user);
 	spin_unlock_irqrestore(&data->lock, flags);
 
-	of_platform_depopulate(rdev);
+	fastrpc_cb_devices_destroy(rpdev);
 	fastrpc_channel_ctx_put(data);
 	return err;
 

-- 
2.34.1

