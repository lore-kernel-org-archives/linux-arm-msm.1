Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798541331;
	b=IX9QORw2sas6rwGidbVtvdwrR4CG5W8uvRiFRmiPLXAEx0LiqqP9lnLGgcLOmAs3Q1hp
	 LUJy/ZKlKDqZEAt5MINFW1P/dul/EmZUuGaX6sKZhW2sUE+dJ5ngWP5o3bzgEAtAUpCOd
	 p6SvOIyQMKe7H2kaNiBhnZu2wWEuBM8z7R7ZEqbs6btYme+D3m1nScV8IpK4TadcRmU25
	 2FqYYp5+NGHwKgxgAkZrmffLqlwb9CBkdg+SHJIfOhWiD+knAcBFnwf93j7MBDfJU27BZ
	 RKCk+ZgpBpN1WccAX5njEvOUypzuyFiNS8cD+6J4Fuygfufsp42T6Qv00+D7I3oL1Lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798541331;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=cJ78fHfovt/cOsHSTdRERRopYKZkYqzoPjq6zuTI9No=;
	b=R0mOJIK6XZQCMpuMY8ZMsSeEYIfDAZyEJY731qNf4dBSzJUkeDEVJGbySYYH8FXSaZPn
	 +IqfsPIzx+NGghyKKJg+Jhw6gS2dCQy3THRy3slUPoOVWC6uJo0+UPpT2+nRri4zi8i7M
	 NLGmctw9YxMQCrHqumBKAWqJphUMJtaJ0fHqrhfZ9Owqxd8hqBWPJVgu63wwRanvqIAu5
	 rq1pPRAPWRzMcZ6HnZ0ha9Plsedjq+SkakpHRinzLU93odMIjYyzlMwc+q3dr9pMNzNdM
	 xe7LHOUlodO2rc4dc8ZXsl3NiAFlICufAsUgnFAGfeyOvPXr+aZw+3/JiOIvzj5yELw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cH2eELc6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IKtchdab;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE6EB606A682
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 10:48:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE6EB606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cH2eELc6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IKtchdab
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BT7kZDP2405466
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 10:48:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	cJ78fHfovt/cOsHSTdRERRopYKZkYqzoPjq6zuTI9No=; b=cH2eELc6AZ6BZUf+
	+61aEuGTIAJYQBcVYRQ6Rm04bwCz8oNjPszYyH9F3vkbUx+TtwaaphSSUldqbpp1
	aWUILuN7Vy8FzBV0G8+0AIHfszzP1J+UhpPMXOFjXggGp9FBN/ohURqZGa+B3wB2
	Ci/+v9sgClazpyTVwIPzt/yKICKa0J9k0iohIXw6q/TMZh0CPCUwouO/FkDm/l6h
	Dvr1yyrpmC9lzFYepfTNdZdaVHrEoa2mhdf0/IwuN/6eM3o+6SJtOx1QANFmb/E8
	Q75cSRaZzKjBwQ6Foy6aiOPXT11+OMITe78w5C0mLKL0wk/OI/MQD745L0upKhAW
	LZ/XBQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juy4qj2bh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 10:48:49 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-95306fbeb58so603019785a.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 02:48:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798541329; x=1799146129; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cJ78fHfovt/cOsHSTdRERRopYKZkYqzoPjq6zuTI9No=;
        b=IKtchdab33Rhq4HvDzMwelUghbvJliKgTQXp+Vk7LXknTmhQIi8x6lh8jj5pSRpEZr
         P5wQiWY9RaWOlVBgXrpwA7sDWbdatbohRDz0aXia5GX9NLTTOnQvYDXBS0aGzG9w6Mr0
         LNmEzyMYKFTqRd1BB7bvuS9V2nv/GgDryS0u1a+WKOpCAPA+6yeeL1bNGlg30QsfLdw5
         rZ+l/HaucrntgljL57uXeHrBO5PZRVPRxZnBg+mrQ71i3BWToqttnX+GeuTwGOav5WYK
         CYem9nu/PQIayuM5akP0UWCo8CQrL8wvlSy0Ckv5rHIr0YJS1BGrWBb3ZHnP/VdqjThe
         MtAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798541329; x=1799146129;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=cJ78fHfovt/cOsHSTdRERRopYKZkYqzoPjq6zuTI9No=;
        b=xMxJyf2/QC+YDHKPVbploV9t0S2PzDSeFHdKmULwl9duF5/Xi8zlIGoOQyWuapHh42
         jMd1GTQ1iMko0nlFajl3bL+mI4wnM2Vq2bbqGwmfgTwhNDT4E4W8LUi/Qt0u98V8VyUn
         eQ1hyUOQSQtUKwzkSUsltE6wD3q1jh7HddCYymui4R2QgVg7bMILYraldn+NHF1Gtt8p
         rvjpg7b9MrmGoCTfIUr7nnidn5dnL/SmZP8uuHeRKyCtEdiLWlTJpWMMI/BYCGSvlYTS
         dU+GHdGJxoo2Y6AvmF4xiYHDTbBJ4XW7RzQZXY1ZVLCDk/2snskQpoXxHNEOUSkFtPHh
         6Ysg==
X-Forwarded-Encrypted: i=1; AL+hErEarSCzPy6GJL6Fl+mXwMtcgZo5j+KBzl+zCuEQuYQf7GAGZwrOBqBr/jfKQc/vWISi8TXzBFdKRxfM0Em3@vger.kernel.org
X-Gm-Message-State: AB4q+uHKEQswZvBNChn48zfaojjLmDYbHYl0sBw91VHzrGZ3Tch6uLt0
	kflYtRcFB9a9n6CIbffIZja+rWZqwLTWDq0GShBjKLcKJyIyJ+ZbRplAvkDmhSV6/mC3+0T1jL8
	/ZG+NskVV6c8WIGVA/RGOVjifEow32qKTPiM4blxlG2w312q5O78z36XL1J5F17FOW8dw
X-Gm-Gg: AZFdTZfGSCLBpqUccyRn52ErR79VrxiUgWT9SuhDw9ZBIDhNLIQ2XnF/TJHcVcgxhO7
	8aSIpXb7SBFw9dJNL0rQZu8dAeRxL8G6RSpZBqlaApFBiGqx6QIiIA1HlK/BXrZpkB+ZkSRacHS
	lV7EcFxIqhzqJ3R/zfM/G0iZCHtMMODTO1l/IPhzMyXOZcdq212qU1zsJgNAz82pNsaQ5DRhTku
	5uERsR1p3dZ2jTjrqTl1Vioqz0vSGOVZQOkmjVKu6NqnvOiAZhn9N/RPq5L5GudiNNgUwLPtSuG
	EPaEEJhy3rU4fkhAE8eqJ7dCnHXV/67/OmxkrTfU2B9nieZ2u2nIYqFGEW8+Gs7lCWjLXSJfTHy
	7A2og3k8UeR7R0nQREwsxyk7ZPMRGF7pbp4baT5F1sMjGhknUI6NWT0w5uvmfCZ1kmnyajGNK/j
	c3f78clhZnBkllJu0niTnNOGvcCUBCODBvMWZ5E3heqXlKoxHanvqcaxd7kJrQ694L0qQ86x7By
	AOQ2H4=
X-Received: by 2002:a05:620a:4542:b0:94c:ed16:1008 with SMTP id af79cd13be357-9562c0042eemr4110146885a.79.1798541328987;
        Tue, 29 Dec 2026 02:48:48 -0800 (PST)
X-Received: by 2002:a05:620a:4542:b0:94c:ed16:1008 with SMTP id af79cd13be357-9562c0042eemr4110143685a.79.1798541328532;
        Tue, 29 Dec 2026 02:48:48 -0800 (PST)
Received: from tern (2a01cb0807de0d00b3e43f06996e032e.ipv6.abo.wanadoo.fr. [2a01:cb08:7de:d00:b3e4:3f06:996e:32e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef09175d3asm67383638f8f.40.2026.12.29.02.48.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 02:48:47 -0800 (PST)
Date: Tue, 29 Dec 2026 11:48:44 +0100
From: =?utf-8?B?TG/Dr2M=?= Minier <loic.minier@oss.qualcomm.com>
To: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
Cc: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Subject: Re: [PATCH v9 6/7] dt-bindings: mfd: pm8008: Make interrupts optional
Message-ID: <azOQDCIs3PovUFo4@tern>
References: <20261218-pm8010_i2c_support-v9-0-d2559081e265@oss.qualcomm.com>
 <20261218-pm8010_i2c_support-v9-6-d2559081e265@oss.qualcomm.com>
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
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261218-pm8010_i2c_support-v9-6-d2559081e265@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=Sq8Fe/O0 c=1 sm=1 tr=0 ts=6b339012 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=U3KGN89A6gPYHXKV3VYA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: n10HZHCL_szRxHFzCPIwRQ8_UxTuappY
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA0MiBTYWx0ZWRfX1PGtzdQjiJqz
 A6EvzHy4Ok74J6K07KQ0GmG/wiSMAUtZWBtqESt8qZEqUJ+um42BKuoM6fpdFo/t8ULJn0BxDfK
 b8mmUh2XoqnVx6zoErmgegK6WccFA7UzLYl5eod9W4kRN5jRwDu3CZhLna4CUvmn01OBpjzMbMR
 hsm/3Ffm0zywNP+s1aojBbK5rZlrHLpa/nIu+S6kbn5vsFNqr7uVpbTfgo5Gx9I94qJsIAtPdWF
 Bk7XqjFZum1EAPU6Y9ews7wViIxcoJKLt/Fw03l2ZCUr/d5buqZKVJEvw0WW0XSs5bijB5v4Mub
 bgRDN5GpJVgj8D1KSDV4lT/eO2W7qi4KRrcqkPBPa3YQkakjMx/oG1Z+LOBojZUReqeYuJJTxZr
 x2zzD1h4sgK8uuleB/9YtHGRNgCQ9/bonNc+DhxzLPAijS/XYWi3ac2hpocwrMqTjS8aJRm53ZC
 /H1BGxi6wZfI60NK+iw==
X-Proofpoint-GUID: n10HZHCL_szRxHFzCPIwRQ8_UxTuappY
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA0MiBTYWx0ZWRfXyNNdUTUBJlIg
 cn+U+k/fAT7Jx0BCsuRoHM8K18fMd+pRtm+i+odlvqhr7nrccaEYqB7upn6Zoe02QWz34nILd9z
 j2NGoRqGndLL1Z/5tQoE57/mjR/uhMM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 priorityscore=1501 bulkscore=0 suspectscore=0
 adultscore=0 clxscore=1015 phishscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290042

On Fri, Dec 18, 2026 at 05:14:05PM +0530, Kamal Wadhwa wrote:
> @@ -113,7 +113,6 @@ properties:
>  required:
>    - compatible
>    - reg
> -  - interrupts
>    - vdd-l1-l2-supply
>    - vdd-l3-l4-supply
>    - vdd-l5-supply

Along the same lines as the interrupt pin, could vdd-l1-l2-supply be
made optional in v10 as well?

On the Glymur-based ASUS Zenbook A14 (UX3407NA) and A16 (UX3607OA),
LDO1 and LDO2 of the PM8010 are unused and their shared input is tied
to ground, so there is no supply to point vdd-l1-l2-supply at. I'd like
to send patches to A14 DT for the PM8010 that would omit it, and
dtbs_check flags it as a missing required property with the proposed
bindings.

Something like:

--- a/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
+++ b/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
@@ -113,7 +113,6 @@ properties:
 required:
   - compatible
   - reg
-  - vdd-l1-l2-supply
   - vdd-l3-l4-supply
   - vdd-l5-supply
   - vdd-l6-supply

The driver is unaffected: it registers all LDOs regardless, and the
regulator core only resolves the input supply of an LDO when it gets
used. On the A14, the PM8010 probes and registers all its LDOs without
vdd-l1-l2-supply, and both cameras work.

Thanks,
- Loïc
