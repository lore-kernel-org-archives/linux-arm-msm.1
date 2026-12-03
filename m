Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796320475;
	b=qSrii3owFEC2KcnTXU0n0rPjhwtDbVHrxfqRkw9sah+/UPhyq96LL34CpPcmio8WGZ9b
	 Ua+KN60Wv3ZfI217CxyqEkDk3MQC2VHAJ2hogSRBTXww2kN8zbCAI1u93RjE3X9FtjQSW
	 vkpSLWCX1TZK3LYHWTjfF9VfW3uYtksvYWkVHxQM2nPI4Pfo7DmO2SIPZ0SuASK4b7v88
	 /l3bXKHl1j7m6B9bxFP/N8Lt0g9FCcObJkuLBwZF4k2TdyN1AAfaubhhgkan7sGpbzCFG
	 1R9fY9VFFaePT3PnzMFnFDfRg34n7XzQyx/o1ZHIJHk8BmYlunb7Cma//lyMxbgZiPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796320475;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=2g0j8nq1irdIsjtFO5Sx2wXC+i4uET3GonIkSBhcMPk=;
	b=SJT+pa9+l2sJ4pxOsnc0MncYUUWarUW163FTFOyan/KJOLH4ImAx6umjqkOCOuude5PE
	 /pT3gkSWCWgNUp1e0LrSR3tqxttvDhkheeT0qiAFSVuRBB8lvC/nzEYLFB8wWjpW/13s+
	 94rSKJcFcgTFvHasEFv15zVWSCSiMtj5oZYP0HFjWagstSBZpd4EPsQtJVAHMUBACN4Jn
	 37asaCbCeMkMEKDbuef//P9dcmvU/u2g0IKQrlsj5X0gxsyoS4ZIOJkiEwz+3zbnPG9i8
	 6f1NUeGxUHa14rafQXO6+VCRXNm1D6JTUTMFQdKH/bdcq2TeEBqV4YpTvJ4YviXqzZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bhfezbor;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QO5DXdp4;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E5EE606A32F
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 17:54:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E5EE606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bhfezbor;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QO5DXdp4
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3FmKRn3444743
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 17:54:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2g0j8nq1irdIsjtFO5Sx2wXC+i4uET3GonIkSBhcMPk=; b=bhfezborr4ItBNkn
	PLRZyrton3VR1cXhhxfOMKngi2Q98WfVztX75NUyxuJuubq2xiKKqE15K0WToNxP
	s7mpRu+fHCm4mu2nLPmq02HcVXC3H/0JvUASrjUJnby+7twKegbbUh0xYUmTgWy9
	LSzUBZ0ZWgp37Derf9rjpTFYRu5NxnldJpbVcyF49aM8NSix8bf2+tocqcMYZHof
	q6SAM453RDhbzX1cyucFYZuteyuEXaUp+sX/PQqdICOoOg0GWJNHMMYjlVj8sXiN
	nFCmjjXcCchMXJnynxgkV1U2lkFOfCsvxyhtyS742T5E299JblsOz7JtAyBDAct5
	h4nDJA==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb28gb77c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 17:54:34 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-382af5cfc58so27935eec.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 09:54:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796320474; x=1796925274; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2g0j8nq1irdIsjtFO5Sx2wXC+i4uET3GonIkSBhcMPk=;
        b=QO5DXdp4XNJqIOxwpdHsN5nm8ufnQ1z4+XLGWgPfv8UH3cHRwlFhW1a152EF62JBwE
         7c0QdIN0T6Syw4MfykKpFMsjc+h/3zKGUG51OHaTkmJYD5moDygAK+aabmeFPGE2AfSs
         FKp1Orh+R8yoYiI1GBRWI2km6c3n/IWnPnWNLWAjAvkkICFT84EH19pWmu+DMBByQkMP
         m8PrR88XKO+wmNO2dyFM7+8azCXWPUgv2muANVYsCTvdlIwZBnMRLsO7CuQOqZcQ7YCF
         BD9R0EuqLKzxg4BZ5ZT4aItBdGttDzx30/NzXL3+d0PYL7BRvVR/flN6e32L65QtBgjb
         KF8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796320474; x=1796925274;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2g0j8nq1irdIsjtFO5Sx2wXC+i4uET3GonIkSBhcMPk=;
        b=nFsrWsjp7GIlNf8h3zfYT02o5FSLNTvl7mtoKJj4Q0Du1AaRMbkl6eoDEU94Lmow0u
         TEpMZg6A+uufQq3bvJZaiZHoqCU595APmrYfvgIMV0D0V65YWGjWF675bB4RA4TNtzys
         KwzloosjHeMO9tjJRTa5SCcsC6f1EEP9B7f68/9CNoCBZceb5H1S+iO/TIbxtjQepHSU
         CgtH1b2wEpnSZF5iPSxFiru8CikJkAmJL/Ogk1fqgTG09Mw0HIpGLmHdc8GNQj3zOZ8z
         gM6pKe7D/1uC1ACCVU7OD2BzpQOdZV3+Dp2eJUMX/K6oyjU8xwnPRYo8GWIwHb5oiMk7
         6xsw==
X-Forwarded-Encrypted: i=1; AL+hErE49RA85EOgmZTYEXHHIE+wl0DgjNNKQWjgp4LWqsEerjYurp6J9Ynzmwkem3fMFgMwnAbyHgNL71YS9lIa@vger.kernel.org
X-Gm-Message-State: APuU4Z9eTLt1XAuCRG/Acaw1IZk+a3A5xZlsC6IBtMh+0PD1jsZUKWAF
	5lj9vjBuykzREqGsS/oG+lH2n3SGGprldyODugnZmEu4cIOHo0H4hdsASkV+zdBTX4FF0Pe89rz
	0cC0wt4wUbhg1JWzuFSu6Uf48svHiQVd4juAb8JzVyfSUY2g0JjHDVXO6JuKdf/2DIMAQ
X-Gm-Gg: AZFdTZdnpnMnUHWiCHA22JFBDKQein94sxWmCf30i5rJO69pNRT6CWZUFEZs972Eyyb
	0ztfaZrgCJEukp2p0b+aBsR3S2F7rR+3Bmyi/5nOcTWN8eRhp1ZhCRHLQA9i8BHghSRSrmlPP5z
	ekBFLevl3opVhYDGEuwCqhQf/vD5ytXPfcnNZoxIruA2bj4FCjEuMbAr7gskoq6wXCHzrH6k5C5
	hzx1web2KKpI7apJ/Kl2i2sDmb7puLXHNuTfs8OwtBA0hQPo407LhnNTVOKVXu8rk/dsSgDo1jB
	DhTpEs9IeWELyPM2Od2SxsgHDt4VsYvbQdQRBjK3YryIh5yYg/fq7H2PF7HF/F/1bqajOda93Ho
	J5Py6PCtXBJzKwoiigMou2CscFi+fnyxoYM8oOGhwYh/5ukSkrvGg2QhfKPn78q5/QaU=
X-Received: by 2002:a05:7300:cf84:b0:386:ebc5:3dfe with SMTP id 5a478bee46e88-386ebc53ea7mr20942834eec.22.1796320473851;
        Thu, 03 Dec 2026 09:54:33 -0800 (PST)
X-Received: by 2002:a05:7300:cf84:b0:386:ebc5:3dfe with SMTP id 5a478bee46e88-386ebc53ea7mr20942799eec.22.1796320473150;
        Thu, 03 Dec 2026 09:54:33 -0800 (PST)
Received: from localhost ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386aa203267sm90552149eec.0.2026.12.03.09.54.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 09:54:32 -0800 (PST)
From: Sarath Ganapathiraju <sarath.ganapathiraju@oss.qualcomm.com>
To: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-clk@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, prasad.kumpatla@oss.qualcomm.com,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
Subject: Re: [PATCH v15 2/2] clk: qcom: Add LPASS VA CSR heartbeat pulse clock
Date: Thu,  3 Dec 2026 23:24:30 +0530
Message-Id: <20261203175430.2640854-1-sarath.ganapathiraju@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <6ebd7ef7-beac-49e5-b24f-0ea1d6a2baf8@oss.qualcomm.com>
References: <20261130-master-v15-0-274a1526c9d8@oss.qualcomm.com> <20261130-master-v15-2-274a1526c9d8@oss.qualcomm.com> <6ebd7ef7-beac-49e5-b24f-0ea1d6a2baf8@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: d3L0Ni2TYpERszdO9xUji2_9RK4NziLn
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA3MSBTYWx0ZWRfXwL3ALpslloGI
 xdcTQWlq7avhGsXYHjoWCt+oYzuDeg7B/ITanuPPwE0Beyea7//a5anuvCFfzhtQqwgouiZF6+k
 RqXjmAh8ev3zEgzD3sCFXvoBG7v3uDxxdvtOQpB8UFVju9MZ1MqpNKxu19dtoOdVPHQfUemkxjp
 5TReGdUWSGEQ5EmTusOGdiQb7cjCuYMyI19ACpJi1igru4YkuUnukKl3JPSQ/B0h0TowfLWFLus
 qxycjxXYJ6+hpj+gjWqZKn1ss2rHegnf60fxVOwkTZsr3f8NDF2q8UPjbnavXthE/yq50lPyhrV
 CXcAoE/f8WwhMbtD40qIgG+jASvclv3JFkWd05VKGVhKRqb9PyZEWxDlS66qR1BhqZM52YDT4sb
 XNE5FJAgxjbw9OSahxeUHumfdEMYfpFe6K+cV5Eks98WUBUqgvhVsMZHDsf4recF9feHBOO1m/g
 U7Z6Ds44VDfvbQeaguQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA3MSBTYWx0ZWRfX89+QZpIhAHn9
 D/SWxzB00TtTqLIbn3wn9A0cSnZoy0LTT/OfnKh+QXAHFOiFVpj5soUGYF5qvjBdXBpKwPAH61C
 S7VOjMXOjlL7VdbSH096e92JaqB2kk8=
X-Proofpoint-GUID: d3L0Ni2TYpERszdO9xUji2_9RK4NziLn
X-Authority-Analysis: v=2.4 cv=Za+IpcVA c=1 sm=1 tr=0 ts=6b11acda cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=idjqLwiCjBA9pFW0ahoA:9 a=QEXdDO2ut3YA:10 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030071

On Wed, Dec 02, 2026 at 07:13:49AM +0000, Srinivas Kandagatla wrote:
> s/lpass_heartbeat_pulse/lpass-heartbeat-pulse

Thanks, I will rename the registered clock to lpass-heartbeat-pulse in
the next revision.

> Pl get the data here.
> data = of_device_get_match_data(dev);
> you should never have this error because your dirver will never be
> probed without the matching compatiblity.

I will move the match-data lookup after allocation and drop the
unreachable missing match-data error path.

> may be just add err label here and goto from the two err cases.

I will use a shared error path for the runtime PM put after
pm_runtime_resume_and_get().

Thanks,
Sarath
