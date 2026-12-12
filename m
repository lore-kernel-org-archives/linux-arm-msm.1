Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797117452;
	b=EAmo8ppKu3w4TSaDzHXZEJ7zKDJAh9y6vu1w8JQ8+vTlBecEgZjhEiEanBqXM2oi5kTP
	 7azk/tAAWemIqq8vjXQD8JnCkcgEY0U1Rtv4PhpX07RY2Y2r5WQg3OXcT4bQkagq+LuPh
	 vMb/OE6ABNReqD40trep5Yn7vp9zXn1UDDNcXMXQ7OOig/osnCt12+ex0jYKQOut2DmB2
	 JSRyIQTf/QJboouzrSZJbfR7EBpiPFCBG9qut0CL/Hm/ChzstLRWuuKx1oVRqKHygCazx
	 1TJ4/qHrU6mfnLFkMvHF6883fkuErvX03/BX9A0O1lLXvmNhRVdbukSDTQ+YBUzYzyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797117452;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=EHGuq0sttPczsEbXY+C2V29clZKfMhHPEfDbrIIoBVM=;
	b=Sx//5BTyqznfN0vgdzZHEGHiqgUtdeYZBG5O4PJvl97yf/duYADAiuCGjXoGb4vwZunt
	 tgwyDEJn83p86hWHIA9W5O8sZG8e6ciMR/N1nftmXXSL0XRYAImb6OpbnOTEofElanG18
	 9Y3mZPO6pN8ZIIgE1yiK7PRj7meDX4T0M0Z5ahcQHmsYPqKMlZQxxoBvNfytBXLrKqMb0
	 j6KDQEcpPpcY0shoSWMXZdf+PwBGF2r3M2FC2NER7YlxgzpusPGuDDkomAnvUju0HJbKj
	 OBZlR/ufZ0se04n6oAMryXQN5/tZZc2JPzVn0cfnh7kNT5Ynh0jKxphCF01DbDSsqiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e5mNcgul;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WbBDX55c;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBF0D606A338
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 23:17:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBF0D606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e5mNcgul;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WbBDX55c
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIaZDQ3693411
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 23:17:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	EHGuq0sttPczsEbXY+C2V29clZKfMhHPEfDbrIIoBVM=; b=e5mNcgulnoUc+dHA
	cNO6TZTf2q+rqFujiwlDh1GcU8VbBjKrNTbuUYwwKtQ69gzXgIR+XUEDgGUivlCB
	ftVk9N+jgQjQSj+15ivCsrDp/IXb7MtIEVEhF6alEd4M8zIckf6EPJn9Y35OfpWt
	yXd+w9x0e8tlMVUtpCjylmVy3ajI3g1sH1uSie0UCdWjQmvdMH8c1aOFi7WtlKdb
	ZTz1X/kul+rDw+68RBaMbPR22KR/ZZI6g7pgwBve2HKO3PvhCtWy7EjmbN7ya9cV
	7WY4nrbVfa2UGamqhYo6k5uhKxNBvJSKTMqdwEsZNZDPpgaPLpfa2JZVXP9Tx4Jb
	MBqw7A==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgygt9nmr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 23:17:30 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55ece60633fso2803401cf.1
        for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 15:17:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797117450; x=1797722250; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EHGuq0sttPczsEbXY+C2V29clZKfMhHPEfDbrIIoBVM=;
        b=WbBDX55cpUd2W+G9s1bgAB3WTZ6a8KuwFwyNgLUtskvdIGvpd0q2+jpIQzpKuIjO1p
         nysGEWeYQZ3jFe8VaF9aJsHvY2YPbeD/6b1FLPVl2sNhJfPFHGhjievoqEB8NtfTvVEc
         xt7U86thNxViQsv7+3Sc6VMiM1e5h9l2AljcAxfTXRb5tSjzWrksCglVeQH6xcgq5isf
         JX/dT3DSbSDGB2DgAqtNs7mDeTbj4xNqJyIJhzE4Qm+xTam2+2jLlMYlM7ZrwiAD9104
         8hAd0UY5r2V7QGApLwxnVqg3/snil1ZBPjkyksQOyEGtfljMrcZ5h88by19RIK1l05tM
         1u6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797117450; x=1797722250;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EHGuq0sttPczsEbXY+C2V29clZKfMhHPEfDbrIIoBVM=;
        b=DHTZ//PmuC69/AmoJRg2IVbEvY4hxC01KY9Rxs31emMkt8NmwLacdGzCRbZ6tcYrR0
         5vUmfnDBK12bCpa3XCX+YdEKybJ/8XDGzVvnRna3t0/X7sAJqxZWMLufHj5fY1GyxhNa
         BO9hYSN3z3pH9wqQjhZmSrymcGLz75I4N4GPtdaLYhptARXbEa57N2q8q5WZTr04nnl/
         xhAjdlhtnOQSnE8bI1yIpBhYe0JDhNZzxTR/1IG56QXIyGGIsHwhZIiAp9bPcxVM5tKj
         92e8q7t74X4TvswPXnEVIsgrkExCHfAygVDbldVpv5jdG0HyyFiJ5MEivMf1lD2EqJB6
         hPjg==
X-Gm-Message-State: APuU4Z/ZtSD2zzB3Os5mCcQOSkjuDjdKBqgkn0tsiJuAwCKbtm5+mV2l
	SwX7jYYD4mvJUrK3Javnc+Sf1kO0rL01A7S24Jj6ARsSQj35qwgot7u/7t1gxyMgTmF2CWZKwWv
	qEwPglWjovN72kSJd5SlxmoqMYtMZZP5UqVsODFD5Lt70FHKgsbsUfXuEVOsM2MV2P5fz
X-Gm-Gg: AZFdTZdqqWPSZq74wJvk+c4tr3ypTqMVTYv7OQFkjtNI2+Ao9Kq6hpFITUkw1mmi8QV
	3MAacgGX2kCl/Cz8jAwbUz2XIRRyYF0r1NTAeU9ruKLoXvpWi/b0O+FkXidlSeBoXhsIgSoX3h4
	DUY/ECf+dF+go2e90XOwehhlqFQOr8u84bwG8wusfEzA7qvIJ+VYctjvr3ZGaShujEdqi1PpA+6
	qDrJC2gQKxa8b/85sH8xoxkKKxI7Tuh5aB2c+ueOESPXqysAOnC1gUR2Y44JpTK7cnjFq3rKt8k
	rkPZnGTVLEGnQf8DiD3+ztRRrLfrT6M8kzXkhKE9f4ordBm4iv6im9Eu9P4UcVaH5vDEDbet4wn
	Mt83BRlexN8Bkl+Mw5Jr2yXrKNN+lil/vfACAtNnWAOG6CWsNe+ooDr78nm8si68+zuuCW69hSg
	VeQGWxyrit3YBev4ut4uszuF0Kv1FS5J8VWNL81sjSSx1ZlNzT0X3mMtB8T+ULGA==
X-Received: by 2002:a05:622a:a881:b0:55c:f5a5:3902 with SMTP id d75a77b69052e-55eab5f0879mr38140691cf.71.1797117450049;
        Sat, 12 Dec 2026 15:17:30 -0800 (PST)
X-Received: by 2002:a05:622a:a881:b0:55c:f5a5:3902 with SMTP id d75a77b69052e-55eab5f0879mr38140491cf.71.1797117449623;
        Sat, 12 Dec 2026 15:17:29 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51afaaa36sm369124e87.43.2026.12.12.15.17.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 15:17:28 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org
Subject: Re: [PATCH] drm/msm/hdmi: Do not put runtime PM in detect_reg() when resume fails
Date: Sun, 13 Dec 2026 01:17:23 +0200
Message-ID: <179711279308.3092400.16885640491441365050.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261129-s2p-c04-v1-1-3eeebb302b72@mbzuai.ac.ae>
References: <20261129-s2p-c04-v1-1-3eeebb302b72@mbzuai.ac.ae>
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
X-Authority-Analysis: v=2.4 cv=FayiV5+6 c=1 sm=1 tr=0 ts=6b1dd60a cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=e5mUnYsNAAAA:8
 a=zUFaLUPGn2b__EvcGCMA:9 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22
 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX/f0Fcp8RejMN
 okGI//6J6HU7rVJ/nRegucLbYkG9I9oJNmVmSdGNnaTrtYFd8O8g89Xi+bwjsuN69Wx+Rt9eRyI
 TCkSo3C4QK6AtSqC3TQnYX8eHzAH9AplJd4Tjb1bOaYaAD9EscNiGcN1YCZEqaApA/1gxjgEb/7
 5iFfGxO8IRjZVKdNJ/VJiTkquE9A5WvX63A3lXl6AshrpZq57EGRUR6+FzSReiCanCL2I0ssq0x
 Zcg8zZmtUZpEWOwvWvXZMKXV6sL/Ly9CUTQDtknauGV7uauYPt6/0J92vk7Wa6YwQ3LeQS4NHxX
 gY6muVcFruI3h7gsik/ur+SL1g0tUyMcKZ9fRrTL5TIERO8q2SMR8RMeMG0i0OJ93egqjtSSHHU
 nL3XwbP8feelCIuttoqvZCznaG2uQbZGF6hqbrK6QSho4N+xYrc2U6iDXKmUhE5zmZH49PsixZC
 4Qju9Bf2IfKpCQBEeww==
X-Proofpoint-ORIG-GUID: xsl0TxCIl6COLVUVrnhUSadwh8NGFyX-
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX1W2tDLKkdf4C
 xkPLxwPW4HOfI2WOC7FPbTXC5KLxDR9w4Hzg3Sy0JSK6U/8g2S0Jtaz4TsaBGBbaCVBF8s8XxRo
 7NHGgp99klrDfi1DPhn9MvXK1QLjqys=
X-Proofpoint-GUID: xsl0TxCIl6COLVUVrnhUSadwh8NGFyX-
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 spamscore=0 clxscore=1015 suspectscore=0
 adultscore=0 bulkscore=0 phishscore=0 malwarescore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120092

On Sun, 29 Nov 2026 11:26:23 +0400, Arina Kharlamova wrote:
> detect_reg() jumps to the out label when pm_runtime_resume_and_get()
> fails and then calls pm_runtime_put(). The failed call did not take a
> usage count, so this drops a reference owned by someone else, or warns
> about an underflow.
> 
> Only read the status register and drop the reference when the resume
> succeeded.
> 
> [...]

Applied to msm-next, thanks!

[1/1] drm/msm/hdmi: Do not put runtime PM in detect_reg() when resume fails
      https://gitlab.freedesktop.org/lumag/msm/-/commit/fcd2b606f91c

Best regards,
-- 
With best wishes
Dmitry


