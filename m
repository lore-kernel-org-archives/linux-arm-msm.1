Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796028316;
	b=ZMBFHrAUz02mVvsgLoGIJamsJtuzzmuIUyZMDdsAYgom1EJypWmYHjwUYi/3L+YWh/zI
	 FKLbUTXVrJ9f5oZ4OC+MRrAYz79zddGWlKMIgnFCFahn03Xlz1yDF7EHJ+K6X03cMiajW
	 lVNEgHnfQ8WRqmMfhWSiCulEHEzgLm/8T00SVk0cEKhIHaBthJDFK/J3/I4w+ypjDQ5Yh
	 TIYcRJt2MJmewEeYidDYzkDBVfuH7yr8vo4m6KAm56jBMMv58T+ENFIPk70YCsKmLCoMr
	 0IHzI+JrpvKDTKdD7Pd6zKKjuuW6IgyPK7I+fCQsqToUPiNEP6i4Ku0XFArEahWVPyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796028316;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=/nJODe7nelZaiuyT671FUpvRXTNczbpOCzeigeJeN+U=;
	b=C1FJAG/NPUnJG4ZPn6Y55IwgAwJEUdpbDosrl/x9TnA/zPhvbpjCAPe2OCN3jyz4F/ac
	 Jv9LsTVKGW/+JYixchUoANut1Ac3RXGmsEM+TVzzAQSKQVAVqDK46pWgotGiXoWU3OaUj
	 iDV9DPk/J368A/mR/xtdamvYOgtMBdeGNK2eC+sBzRqq0GQjYEiUd6zRTWvtHgVkQjS/d
	 iDzdegpPxz3f9XFBGKTzMwWAyfMKuD+0NIb77LGzBYhH7rUbXqo2F9utQK4I5OKSXHRrL
	 A45brfITcZxqbjrbbHjI7UoD8gusmZmT5N6IB3vYEG1gSfmjHovJaIYVxWx4lMVG0AQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KyMCzpei;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KvAnLDrc;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64A0E606A692
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 08:45:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64A0E606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KyMCzpei;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KvAnLDrc
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU8Rd2L2138322
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 08:45:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/nJODe7nelZaiuyT671FUpvRXTNczbpOCzeigeJeN+U=; b=KyMCzpei1v0CghvN
	s8FNMUTmphdkZyF1xBHSBzwNULhyb2y663lT6X6NZDdNLzgdSovSG7gAyBMzQ62u
	JZouC+32Q99TIfJLUkC1my8xyp/+4laqoDcwxdBKZEpwkyC2HmuKwK6AuPVKcHWL
	XbQR+p6nmcAVzpP34M3HkXpeN5oP3Iyq8c78DzaoDKrEwxye9bFmAhN34wGMNd3X
	3TzeArK8JoXsXKQKo9a7sVVJgGZ/7QKZM2QipnEKgrenU09BylpamZ7JmK0Nv8Pe
	kI+UFRGK6dn+wd76d7mgy9sNNVqWs9qrHDUPV2LkDIyUs/4aXECA1s78y1yLCyLO
	t+Ivyg==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j95ndr2pc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 08:45:13 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-54e4ecd1b4cso23261061cf.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 00:45:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796028313; x=1796633113; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/nJODe7nelZaiuyT671FUpvRXTNczbpOCzeigeJeN+U=;
        b=KvAnLDrcAKx4M8jdfCXFSinPyqSlZbSA9XDx8mmYfQyHIQHwjQcvNrMNWbDwr8i9tj
         TbnxQ+OsYoGWvhh2SGToyDJx4VlM86UU/mmzpJD2tC+BJougmS+2HN3PYdoRo4gCYLUu
         CQs7RXF0lKerlalCATdKm2Mhv0W4YANCQqpPmuSX60SJPoXoXYwLx0I/ocJ9/BmQ8mia
         3Q+gt/dQXGPm3DRWxMA65IgA4mcb0i8mxCMv3Qw9Ib+OBGes4zqy5tfLLQp0pdSBFiXy
         Py52lCgzyoEmPeL9GAd2ReloRTIY6DFFPBr9gGTlhE0TFHBtHuE0gttqzLIFrN38c6Cs
         yYzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028313; x=1796633113;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/nJODe7nelZaiuyT671FUpvRXTNczbpOCzeigeJeN+U=;
        b=GCWQIdPBDWKvHnDSCQENEtbJjetYGZwyARacsADBFCOJN5ZJuJDqZrOU3opCSEH5PJ
         NmnhkTpaVixuXWzrhY5mka2modXlrx9tsbeh/qUGRjbXgqtcPPPO9DTjBBTsqIMKxCKY
         9RwKv4TWgm3bvIoxlDEUoIh5v68c8D8Kq4ejDlMYpms1OzInPnGV5Z90mFNkSgPWHndx
         plf9xhWtR7L+ydXy9PulJHsxlIMumIeM6JOqmwWutxghnD7aQHmNaYQsQOD5NN7PHS6E
         U2NJkeAdvCHPNlfLKex+NxxWg5GP3eKd4fmT2DZjB5artySNMWdgjTRu96RetfLFjoVF
         J/eA==
X-Gm-Message-State: APuU4Z+NunEK4yt1Pk6vbQg+pjoKfyeUwAlAycWfqEYZhuVLyjLLzePs
	m862rac6zUqSamH0ynTPW4h6aw1o/akt+hEd/98GQd301ftG80NzRW8eg2H7G6D2sTg4TCN+kuh
	O+bODJ7fMFyj3kp0gG19Sqfb108jFCywmtBqq8/+8vxfsia98bOybWpW99mHqqYkHss8p
X-Gm-Gg: AZFdTZfdCNayy3I1AbLIyc6iTBpKIOZgtxEzoKvw4RxGi7CsW8TRI0HKjzewQmrwyZ3
	3b8VKBIc5IkvuH/HkUKbhm3dkEnSOEfeEE712hjFRi4y3ImEPXGtTRgNEB5/HeCuacN3tEIiNpy
	IsY6eJ193M3cvksV+GB5/NbJPaFg2K0fun5gg0LnZJFP0J+XawU7mh4dbGnwVfS5TfcwdcsS8Ex
	A7h4W4ASV2IS7581jxbAOf3vTvlTuQo+erycwU5hDrBAN/23e5J/bd3CkOR5ZWbEN1gDYXO3XYs
	NDvLMby54PXzMU0KPyTKSEinQ0rUe1PazLL7PTK09KnxoVYoUM/gvud+p0hVcgTFZNiOkon3W3n
	aZ005aIPXphBbKz35wpO2ttSU7/QE6fY+upcezl7BhMjJpWRaY6lb5395CIfw61xQMZH+Jkc=
X-Received: by 2002:ac8:7488:0:b0:54f:7ca7:1292 with SMTP id d75a77b69052e-55d76aba659mr654220261cf.5.1796028312317;
        Mon, 30 Nov 2026 00:45:12 -0800 (PST)
X-Received: by 2002:ac8:7488:0:b0:54f:7ca7:1292 with SMTP id d75a77b69052e-55d76aba659mr654219691cf.5.1796028311882;
        Mon, 30 Nov 2026 00:45:11 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51a161e387sm624361166b.47.2026.11.30.00.45.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 00:45:11 -0800 (PST)
Message-ID: <ab294cb2-2368-4563-a881-398994e35ac9@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 09:45:08 +0100
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 01/14] drm/msm: fail the snapshot init when its worker
 cannot be created
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov
 <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Archit Taneja <architt@codeaurora.org>,
        Kalyan Thota <quic_kalyant@quicinc.com>,
        Vinod Polimera <quic_vpolimer@quicinc.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
References: <20261127-msm-kms-destroy-fixes-v4-0-242b0a3f8e47@oss.qualcomm.com>
 <20261127-msm-kms-destroy-fixes-v4-1-242b0a3f8e47@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261127-msm-kms-destroy-fixes-v4-1-242b0a3f8e47@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=BPgmP1QG c=1 sm=1 tr=0 ts=6b0d3799 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=FCBZkvyOtC7raMs1aTwA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-GUID: tqAI836lk9A5E92i_vNRX_mzya27d-Ab
X-Proofpoint-ORIG-GUID: tqAI836lk9A5E92i_vNRX_mzya27d-Ab
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzNCBTYWx0ZWRfXzHzPwFatxaSy
 YM/EgKTt8TtLYZOoe4H36HZJvv7n6vtPCIX4r9ozS+LIDzaD6J2y10vSFNypChZJEWTVdLn0/gV
 1ht/utxYQUXhdGtwUYkU66PNej1oAsk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzNCBTYWx0ZWRfX90GAyVt8eBmk
 s38Odbtt62V9XiVidxhfaMrtvi1lDd3Fov4GSGqdMIkJrlaM9/y3vZbm57XbIVr+EP//vf6ELdv
 lYrVq8LIW01bI87reByl/HGqpSY1jLNi6/pg5LTKp6DU2E7s2mi05VZu8+f4wELo6ajuH1G9A81
 ug9K+rfwM46oKitgoLoAUet/BqUSbsaJYFTtV+DBy+nqIiAmD00OQAMfAr57mgDC+fN/bmtTW3C
 9cOL4pI+GHm3Ld4Jv47IJSS95Yh8EaMrK8+kKJOJ+FsoZEtjipZOqbumAGXVHkTbqtkRJPgk/sB
 Fwsrcbe7pwJUy+/dLVknP7CeJKU1IcU52z+c1H67rgnmk0t5okH6gNqts3xluxgz11OnQx+JDdE
 N7EzCY8bthpOHlOSnQ2JxevwZJaaA65bL+mIeO6hPOZ3D7jpGy4GLtKiv+zjh6VJS1tSGFfqX1A
 QyXE5Xf8iTTT3gNidoQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 suspectscore=0
 phishscore=0 clxscore=1015 impostorscore=0 bulkscore=0 spamscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300034

On 11/27/26 8:44 PM, Dmitry Baryshkov wrote:
> msm_disp_snapshot_init() only logs a failure of kthread_run_worker() and
> returns success, leaving the error pointer in kms->dump_worker.  Both of
> its users then dereference it: msm_disp_snapshot_state() queues the dump
> work on it on the first display error, and msm_disp_snapshot_destroy()
> only checks the pointer for NULL before passing it to
> kthread_destroy_worker().
> 
> Clear the pointer and return the error instead, so that the KMS init
> fails rather than leaving a snapshot facility which crashes when used.
> 
> Fixes: 98659487b845 ("drm/msm: add support to take dpu snapshot")
> Assisted-by: LLM
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
