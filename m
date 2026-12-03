Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796294297;
	b=JR+rjUS4z8Cm1HPzz2GXKGSLShUtJsNK2slCdZrFqJEvkTfhwgJbtnmsDjnvfWNZhO74
	 kMlapHhAqaL8me5Q3J5oMblCd6WpZvNOD+UsK3PPaAS9e/uuJYOKXyE5SDg3ouHRmLyP2
	 xEz/TwQ/0ZQ6/mLe9VM2F9DHfVnpp2qvHjBx/ExPXLpwNqMp6CBNZEmvPtALXCa1ZBVxr
	 NfAZElBZEs3n90VGXLTPrdY+YWpoNAHhrpiYBSg/bnkJed58VBeYAQQpEMCXePJQHLs8p
	 WFidnoVtatYvnD0ENbkEDIZyeZ0p9v7kS1T/1IqL8gl0XqmFRDp1YkmV6vI3rDM5YEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796294297;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=S8aaTJAVNnrr6RpfXVOPFW3yKl+aTm1U+6Dzwt8scwc=;
	b=1j2mrNG7fZoXbi7mzylUC2bychih5X56xlUIUVm71vpaeHRRPX3F75GyBDW3ScskgH1X
	 XxnrPnfJpEvFjPFgJ/Cm2f//QAIwCP8EimBoaSqL69mSshoLTd63yHNjL24OfaT4rDHqK
	 lHRwB1TZn6PMTNzZY2CwR8BR87ohYo7uFUezzszJMEHMHQ5jxNxCO2ZpWz6Wd+0Dv6KlZ
	 iUaQTy3KviTG9i8RdZB2umT/KHN1Hy/67ff3PiK07rnJp87JnAH3Y4ma4VZq1g46INmCz
	 hLetQsO2AH4jaxDDy1SdxRbi/eXH5o3tGdSnbImww4WeumxTC5RtVcSPkfVSl8ZhBew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hzAivwah;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aJw2RZGk;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3A43606A32F
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 10:38:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3A43606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hzAivwah;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aJw2RZGk
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AGGg63707707
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 10:38:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	S8aaTJAVNnrr6RpfXVOPFW3yKl+aTm1U+6Dzwt8scwc=; b=hzAivwahgi6qgGi0
	fq2UdO+ZntYqXPWP5saNxX15OW1j5mggq6G/cNZynDOiLcQiTHUEGuxUnvXFV9E1
	zwn+OtVwZWSXXIF9ILHQtTSL7HtSxceXCuU6volrJTH1Dect6/EjRdYat/1VvOgi
	aY1wWU4Zx8n6P+X8d0Jd6Gi9FHWxc7QekprxjxOrMiNlOYiAI4NQlf5+LMPVRGiX
	v+exbc7t10s2FbTHvcbct4nJBNpmCMUOWvrwwnKhIhYGLnmwFxkT+LTnN6H9fCHT
	ndTv2FT61+i+jj9G0OdHj/iYAzCWBi4lnnGAJp5LkC/AFkTG3XEfBFV18uzh1cq+
	ffoNgQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb5q5rc1u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 10:38:16 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94965dfec53so156197885a.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 02:38:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796294295; x=1796899095; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S8aaTJAVNnrr6RpfXVOPFW3yKl+aTm1U+6Dzwt8scwc=;
        b=aJw2RZGkisgExWgdrBlU2dK7a40CjXRwyitZOJg5Lsq0Rncj3dIhvR1fzdjA1dW248
         xXYwkBV1J5bg8T6LO7D2hYXEuNfwDzypjyxJJRYt7KFf6i74b3CJe4xcyPW5gW2Ah6Dj
         QpzhkqmNAJZnpxIdt9oK0pHYFicKmEl4X05YVVEKrveOJycLefihC02IkstWlUt2pCfg
         ADs/4ja+aSdqG5fHjMgN2n6w6x4GoHSTkRQX14AGkkNPmaNgjSBkzi6o9dKhPHmjJTFA
         dn/H9wOTjfH+DNqcvHO9aR5pZxJKuCXrSCXDapvpxnbX0s8VowjKI+sePaKPCBgv8BaK
         v56A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796294295; x=1796899095;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S8aaTJAVNnrr6RpfXVOPFW3yKl+aTm1U+6Dzwt8scwc=;
        b=tIpJeOiiyglsMjastHpR2YLfNimcBOa8XXHM9f7eE8RC8319NgoRb9Qq6kt4v8x+wz
         J3SLFeQBGu9YEz4qq7Q3s1X5FMb66kQg+y/nx4zNgJjiA5nr+yoLuXWr6ZLn5gfM/kyg
         B6midX51FFGYv+E9GnNf6fK8Ny3DjMAK0kij0TvYPkMJlj/bleJ8PPqM+PCgUozJ0Cnl
         9TgLlXoa7mEoiBt8Jb/JLT8IHoQ3xbKF3+QgnMWjz8TD29u0nh7xr1qhlB/1MkkYSQh9
         F77SMX0yzYs15bNgK6OdpI31ecQNZwY1gvs6VQOlY2Hlybq/RIfUPUhKYWoQH3oNfwVZ
         TpOw==
X-Forwarded-Encrypted: i=1; AL+hErHzAIYpGIDPbsQD/Izf38TanrF/M19od/zNRw0rqS0zzvh25Z/pGC3u3zTVpZ/X+0RQ6zjFsa1cFQfL7prh@vger.kernel.org
X-Gm-Message-State: APuU4Z8qE+8hHJFCOQ/ZZkJ7TlSluXRIU0zfmIGPz0FrmZ3wgko0vKGa
	gXT8Zqfnnc3uZXkIiGcxrdtlmJdm9sWm04vJQ8rFoDcB9IxsykdWgDITV+6remnSY4MXkd67VNN
	49jtQHPn8U2AH1L4YwcYvXzcuiK2y30sQIyz/jsLkEhprZdJvcJg+yJi+04g7CeN1sp64
X-Gm-Gg: AZFdTZdgyKFzZA7Mw6krQDqPrtsZ0ckRFDeMPcaf6CICWUuePVGlgIpX6wIafPguVyc
	GsUFlKEBSEXYobdNT/Udo5hkELxlEMv1k8nnabTVk0F1TMXt772p2tg0dHzDlXK8qmI06DmDB2T
	mvvWmDn/QionFWqZSZH+v3ggf+HdE7Y8PC3uhP/gv+9qf6sRfiRW4H/wHrZ6OtAow7CBHGZwOo+
	10ilG7tjMz3epQ4DJa5ISbaN0lAv+TDjbufVtcdeZIVurVbQet0kkBZM7cvDi5v8kkbUQ5ZR4nF
	TCywXsvlMG+m1G8Jq87FmXL5VMVqAfN3VhgcUuuKSL91z8Ki/M+ICFtfTbfy8xrStl0tNM8PHBw
	5j/AkEkDCZAVqBC0ADzhOyaAPmXl3wNCn6pVxH1kvcH6txyyOIOdFjmAM/QCrzNdjQpkaNg==
X-Received: by 2002:a05:620a:a715:b0:949:95d6:4039 with SMTP id af79cd13be357-94a746b25admr201706585a.3.1796294295407;
        Thu, 03 Dec 2026 02:38:15 -0800 (PST)
X-Received: by 2002:a05:620a:a715:b0:949:95d6:4039 with SMTP id af79cd13be357-94a746b25admr201703585a.3.1796294294862;
        Thu, 03 Dec 2026 02:38:14 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba36e35641sm17262373a12.1.2026.12.03.02.38.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 02:38:14 -0800 (PST)
Message-ID: <df7d4293-9a4a-4fa8-85d9-0fd0fcba16fb@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 11:38:11 +0100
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
Subject: Re: [PATCH 01/10] mailbox: qcom-ipcc: Skip of_node_put() on phandle
 parse failure
To: Lee Jones <lee@kernel.org>
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org,
        Huang Yiwei <quic_hyiwei@quicinc.com>,
        Jassi Brar
 <jassisinghbrar@gmail.com>,
        Kumar Gutta <vnkgutta@codeaurora.org>, linux-arm-msm@vger.kernel.org,
        Manivannan Sadhasivam <mani@kernel.org>
References: <cover.1796286447.git.lee@kernel.org>
 <07e8f9f574705f164bcbe11e6842c8aec50242b9.1796286447.git.lee@kernel.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <07e8f9f574705f164bcbe11e6842c8aec50242b9.1796286447.git.lee@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: xudj991VcWhAuhpgg7cLSwdUgFtG9D7Z
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0MiBTYWx0ZWRfX8vRvyVQrsU5u
 6qRQb64Uzpw6Fm81FRXiKcsf6ucxXYi0y7NTkZ4QMehkr7Lh2aALS4SvZKKISajnNQGdDucyrDS
 QbSyLpX0c0DLEKip2iL5TFtZP5iLNYKEWxxaKLCRUvB7YKfs2KQkO8w1jqjfbI1hcniuHDe4YWJ
 FFp8HNblCyIVbyTogQKyCjX1clVfykivCXExiwu/yICpN3qTTTnT6AzudalPlvrIWH1p0VrkobY
 u/PR7ZC7m+iobVv1tlJyjuj2lRU58p8R8gSAFnBr19ycAcTTiv0vMdc7Rq+W5Hd7aNdN5ltG2RN
 VTJRJeMWxvw3zivQtxN4sl0M/sUnKkm5j6C3mnI62EX4atUQg/vY4omq3XkSO+BqSAzAHp/8D02
 YYxe6aKPMDPKq5lCVbtG0w3QSoORi9rX+sEMDX4x+ly4U2x4E7JVHRWbJRJPbtfDD74PkQY5UOU
 2R2zL+aafRVlFFfUZEA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0MiBTYWx0ZWRfX/MRNwx5OWbOo
 +VkVoVCZzMSYCeMwoaVops158BrnkwqR54GXr0nZ/rz3hHGBkCbxNswyqAIdopxVIkmiLHAoaFN
 TF1nnRrVIUBF8/y4DfuURNsg0eTDWxg=
X-Proofpoint-ORIG-GUID: xudj991VcWhAuhpgg7cLSwdUgFtG9D7Z
X-Authority-Analysis: v=2.4 cv=Sa5i5fRu c=1 sm=1 tr=0 ts=6b114698 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=c92rfblmAAAA:8 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=QqGuhvugaMujWTeI8gwA:9
 a=QEXdDO2ut3YA:10 a=zgiPjhLxNE0A:10 a=IoWCM6iH3mJn3m4BftBB:22
 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 adultscore=0 spamscore=0 priorityscore=1501
 impostorscore=0 lowpriorityscore=0 phishscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030042

On 12/3/26 9:28 AM, Lee Jones wrote:
> qcom_ipcc_setup_mbox() declares curr_ph on the stack without
> initialising it and unconditionally calls of_node_put(curr_ph.np)
> immediately after of_parse_phandle_with_args(), before checking whether
> the call succeeded.  If of_parse_phandle_with_args() fails on the first
> iteration, of_node_put() dereferences an uninitialised stack pointer;
> on subsequent iterations it drops the reference to the previous node a
> second time.
> 
> Skip the remainder of the loop iteration when
> of_parse_phandle_with_args() returns an error, and only release
> curr_ph.np on success.
> 
> Fixes: e9d50e4b4d04 ("mailbox: qcom-ipcc: Dynamic alloc for channel arrangement")
> Closes: https://sashiko.dev/#/bug/linux-2052db5b-c6e1-4da3-aab4-7612dc67c78b
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
